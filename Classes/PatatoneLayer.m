//
//  HelloWorldLayer.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//


#import "PatatoneLayer.h"

#import "GameConfig.h"

#import "Inventory.h"
#import "InventoryObjects.h"

#import "Theme.h"
#import "Item.h"

#import "CCSprite+Extras.h"
#import "SimpleAudioEngine.h"
#import "SpriteSheetLoader.h"


@interface PatatoneLayer ()
- (void) loadCharacter:(NSInteger)index;
- (void) loadItems:(NSInteger)index;
@end


@implementation PatatoneLayer

@synthesize inventory;
@synthesize character;
@synthesize theme;

+ (CCScene*) scene {
	// 'scene' is an autorelease object.
	CCScene* scene = [CCScene node];
	
	// 'layer' is an autorelease object.
	PatatoneLayer* layer = [PatatoneLayer node];
	
	// add layer as a child to scene
	[scene addChild:layer];
	
	// return the scene
	return scene;
}


- (id) init { 
	if ( (self = [super initWithColor:ccc4(206,231,239,255)]) ) {
		CCLOG(@"PatatoneLayer: Running as an %@ application", IS_IPAD() ? @"iPad" : @"iPhone/iPod");
		
		// load inventory from XML files
		self.inventory = [Inventory new];
		CCLOG(@"PatatoneLayer: inventory loaded");
		
		// load character
		[self loadCharacter:inventory.currentCharacter];
		
		// load items
		[self loadItems:inventory.currentTheme];
		
		[CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_Default];
		
		self.isTouchEnabled = YES;	
	}
	return self;
}

/*
- (void) setBackground:(CCSprite *)sprite {
	background = sprite;
	background.anchorPoint = CGPointZero;
	[self addChild:background];
	CCLOG(@"background set");
} 
 */

- (void) loadCharacter:(NSInteger)index {
	// unload current character
	[self removeChild:character cleanup:YES];
	CCLOG(@"PatatoneLayer: unloaded current character");
	
	// load new character from the inventory
	[inventory loadCharacter:index];
	InventoryCharacter* c = inventory.character;
	
	// file name defaults to [name].png
	NSString* file = [NSString stringWithFormat:@"%@.png", c.name];
	Item* newcharacter = [Item spriteWithFile:file];
	newcharacter.position = c.position;
	newcharacter.anchorPoint = ccp(0.5, 0.5);
	
	self.character = newcharacter;
	[self addChild:character];
	CCLOG(@"PatatoneLayer: character loaded");
}

- (void) loadItems:(NSInteger)index {
	// unload current items
	for (Item* i in theme.items) {
		[self removeChild:i cleanup:YES];
	}
	// unload current sprite sheet
	[self removeChild:itemsNode cleanup:YES];
	CCLOG(@"PatatoneLayer: unloaded current items");
	
	// load new items from the inventory
	[inventory loadTheme:index];
	
	// load new sprite sheet
	itemsNode = [SpriteSheetLoader loadSpritesForTheme:inventory.currentThemeName];
	[self addChild:itemsNode];
	
	// load items
	Theme* newtheme = [Theme new];
	for (InventoryItem* i in inventory.theme.items) {
		Item* item = [Item itemWithFrame:i.imageFile sound:i.soundFile];
		item.initialPosition = i.position;
		[newtheme addItem:item];
	
		[self addChild:item];
		[[SimpleAudioEngine sharedEngine] preloadEffect:item.soundfile];
	}
	self.theme = newtheme;
	CCLOG(@"PatatoneLayer: items loaded");
}

- (void) orderItems {
	for (Item* item in theme.items) {
		[item stopAllActions];
		CCMoveTo* move = [CCMoveTo actionWithDuration:0.2 position:item.initialPosition];
		CCSequence* seq = [CCSequence actions:move, nil];
		[item runAction:seq];
	}
}

- (void) registerWithTouchDispatcher {
    [[CCTouchDispatcher sharedDispatcher] addTargetedDelegate:self priority:0 swallowsTouches:YES];
}

- (void) dealloc {
	[inventory release];
	[theme release];
	[super dealloc];
}

// select the touched sprite
- (void) selectSpriteForTouch:(CGPoint)touchLocation {
    Item* newSprite = nil;
	// reverse order: first select last placed item 
    for (Item* sprite in [theme.items reverseObjectEnumerator]) {
        if (CGRectContainsPoint(sprite.boundingBox, touchLocation)) {            
            newSprite = sprite;
            break;
        }
    }
	
	// TODO: make the character speak!
	
	if (newSprite != nil)
		[[SimpleAudioEngine sharedEngine] playEffect:newSprite.soundfile];
	
    if (newSprite != selSprite) {
        [selSprite stopAllActions];
        [selSprite runAction:[CCRotateTo actionWithDuration:0.1 angle:0]];
		if (newSprite != nil) {
			CCRotateTo* rotLeft = [CCRotateBy actionWithDuration:0.1 angle:-4.0];
			CCRotateTo* rotCenter = [CCRotateBy actionWithDuration:0.1 angle:0.0];
			CCRotateTo* rotRight = [CCRotateBy actionWithDuration:0.1 angle:4.0];
			CCSequence* rotSeq = [CCSequence actions:rotLeft, rotCenter, rotRight, rotCenter, nil];
			[newSprite runAction:[CCRepeatForever actionWithAction:rotSeq]];     
		}
        selSprite = newSprite;
    }
}

- (BOOL) ccTouchBegan:(UITouch*)touch withEvent:(UIEvent*)event {    
    CGPoint touchLocation = [self convertTouchToNodeSpace:touch];
	//CCLOG(@"PatatoneLayer: touch location: (%4.f, %4.f)", touchLocation.x, touchLocation.y);
    [self selectSpriteForTouch:touchLocation]; 
	CCLOG(@"PatatoneLayer: sprite position: (%4.f, %4.f)", selSprite.position.x, selSprite.position.y);
	return TRUE;    
}

- (void) panForTranslation:(CGPoint)translation {    
    if (selSprite) {
        CGPoint newPos = ccpAdd(selSprite.position, translation);
        selSprite.position = newPos;
    }
}

- (void) ccTouchMoved:(UITouch*)touch withEvent:(UIEvent*)event {       
    CGPoint touchLocation = [self convertTouchToNodeSpace:touch];
	
    CGPoint oldTouchLocation = [touch previousLocationInView:touch.view];
    oldTouchLocation = [[CCDirector sharedDirector] convertToGL:oldTouchLocation];
    oldTouchLocation = [self convertToNodeSpace:oldTouchLocation];
	
    CGPoint translation = ccpSub(touchLocation, oldTouchLocation);    
    [self panForTranslation:translation];    
}

@end
