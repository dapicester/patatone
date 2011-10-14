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
#import "CustomSprite.h"

#import "CCSprite+Extras.h"
#import "SimpleAudioEngine.h"
#import "SpriteSheetLoader.h"


@implementation PatatoneLayer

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
		
		[self reloadCharacter];
		[self reloadItems];
		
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

- (void) reloadCharacter {
	// unload current character
	CCLOG(@"old character z-order: %d", character.zOrder);
	[self removeChild:character cleanup:YES];
	CCLOG(@"PatatoneLayer: unloaded current character");
	
	// load new character from the inventory
	Inventory* inventory = [Inventory sharedInstance];
	InventoryCharacter* c = inventory.character;
	
	// file name defaults to [name].png
	NSString* file = [NSString stringWithFormat:@"%@.png", c.name];
	CustomSprite* newcharacter = [CustomSprite spriteWithFile:file];
	newcharacter.position = c.position;
	//newcharacter.anchorPoint = ccp(0.5, 0.5);
	
	self.character = newcharacter;
	[self addChild:character];
	CCLOG(@"PatatoneLayer: character loaded");
	CCLOG(@"new character z-order: %d", character.zOrder);
}

- (void) reloadItems {
	// unload current items
	for (CustomSprite* i in theme.items) {
		[self removeChild:i cleanup:YES];
	}
	// unload current sprite sheet
	[self removeChild:itemsNode cleanup:YES];
	CCLOG(@"PatatoneLayer: unloaded current items");
	
	// load new items from the inventory
	Inventory* inventory = [Inventory sharedInstance];
	
	// load new sprite sheet
	itemsNode = [SpriteSheetLoader loadSpritesForTheme:inventory.currentThemeName];
	[self addChild:itemsNode];
	
	// load items
	Theme* newtheme = [Theme new];
	for (InventoryItem* i in inventory.theme.items) {
		CustomSprite* item = [CustomSprite spriteWithFrame:i.imageFile andSound:i.soundFile];
		item.initialPosition = i.position;
		[newtheme addItem:item];
	
		[self addChild:item];
		[[SimpleAudioEngine sharedEngine] preloadEffect:item.soundfile];
	}
	self.theme = newtheme;
	[self orderItems];
	CCLOG(@"PatatoneLayer: items loaded");
}

- (void) orderItems {
	for (CustomSprite* item in theme.items) {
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
	[theme release];
	[super dealloc];
}

// select the touched sprite
- (void) selectSpriteForTouch:(CGPoint)touchLocation {
    CustomSprite* newSprite = nil;
	// reverse order: first select last placed item 
    for (CustomSprite* sprite in [theme.items reverseObjectEnumerator]) {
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
