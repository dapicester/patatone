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


@interface PatatoneLayer ()
- (void) loadCharacter:(NSInteger)index;
@end


@implementation PatatoneLayer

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


// on "init" you need to initialize your instance
- (id) init { 
	if ( (self = [super initWithColor:ccc4(206,231,239,255)]) ) {
		CCLOG(@"Running as an %@ application", IS_IPAD() ? @"iPad" : @"iPhone/iPod");
		
		// load inventory from XML files
		inventory = [Inventory new];
		CCLOG(@"inventory loaded");
		
		// load character
		[self loadCharacter:inventory.currentCharacterId];
		
		// load items
		//[self loadItems:inventory.currentThemeId];
		
		[CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_Default];
		
		self.isTouchEnabled = YES;	
	}
	return self;
}
		 
- (void) loadCharacter:(NSInteger)index {
	[self removeChild:character cleanup:YES];
	
	InventoryCharacter* c = [inventory.characterList objectAtIndex:index];
	
	// file name defaults to [name].png
	NSString* file = [NSString stringWithFormat:@"%@.png", c.name];
	character = [Item spriteWithFile:file];
	character.position = c.position;
	character.anchorPoint = ccp(0.5, 0.5);
	
	[self addChild:character];
	CCLOG(@"character set");
}

/*
- (void) setThemeBatchNode:(CCSpriteBatchNode*)node {
	itemsNode = node;
	[self addChild:itemsNode];
	CCLOG(@"theme sprites loaded");
}

- (void) setCharactersBatchNode:(CCSpriteBatchNode*)node {
	charactersNode = node;
	[self addChild:charactersNode];
	CCLOG(@"character sprites loaded");
}

- (void) setBackground:(CCSprite *)sprite {
	background = sprite;
	background.anchorPoint = CGPointZero;
	[self addChild:background];
	CCLOG(@"background set");
}

- (void) setCharacter:(Item*)item {
	character = item;
	character.anchorPoint = ccp(0.5, 0.5);
	[self addChild:character];
	CCLOG(@"character set");
}

- (void) setItems:(NSArray *)items {
	for (Item* item in items) {
		[self addChild:item];
		[[SimpleAudioEngine sharedEngine] preloadEffect:item.soundfile];
	}
}
*/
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
	inventory = nil;
	[super dealloc];
}

// select the touched sprite
- (void) selectSpriteForTouch:(CGPoint)touchLocation {
    Item* newSprite = nil;
    for (Item* sprite in theme.items) {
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
    [self selectSpriteForTouch:touchLocation]; 
	NSLog(@"pos: x = %f\t y = %f", selSprite.position.x, selSprite.position.y);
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
