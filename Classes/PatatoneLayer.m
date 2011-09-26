//
//  HelloWorldLayer.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//


#import "PatatoneLayer.h"
#import "XmlParser.h"
#import "Inventory.h"
#import "Theme.h"
#import "Item.h"

#import "CCSprite+Extras.h"
#import "SimpleAudioEngine.h"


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
	// always call "super" init
	// Apple recommends to re-assign "self" with the "super" return value
	if ((self = [super initWithColor:ccc4(255,255,255,255)])) {
#if (__IPHONE_OS_VERSION_MAX_ALLOWED >= 30200)
		ipad = (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPad) ? YES : NO;
#else
		ipad = NO;
#endif 
		NSLog(@"Running as an %@ application", ipad ? @"iPad" : @"iPhone/iPod");
		
		// cache sprite frames and textures
		// TODO: define per theme
		[[CCSpriteFrameCache sharedSpriteFrameCache] addSpriteFramesWithFile:@"items.plist"];
		[CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_RGBA8888];
		batchNode = [CCSpriteBatchNode batchNodeWithFile:@"items.png"];
		[self addChild:batchNode];
		
		// load themes from XML
		inventory = [[XmlParser loadData] retain];
		currentTheme = [inventory.themes objectAtIndex:0];
		
		// ask director the the window size
		CGSize winSize = [[CCDirector sharedDirector] winSize];
	
		// TODO
		/*
		// set background
		background = currentTheme.background;
		background.anchorPoint = ccp(0, 0);
		background.position = ccp(3, winSize.height - background.height - 3); // TODO: remove magic numbers
		[self addChild:background];
        */
		// set character
		character = currentTheme.character;
		// TODO: setup correct position
		character.anchorPoint = ccp(0, 0);
		[self addChild:character];

		[CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_Default];
								 
		// set items
		int i = 0;
		for(Item* item in currentTheme.items) {
            // TODO: place into a grid
            float offsetFraction = ((float)(i+1))/(currentTheme.items.count+1);
            item.position = ccp(winSize.width * offsetFraction, winSize.height/2);
            
			[self addChild:item];
			[[SimpleAudioEngine sharedEngine] preloadEffect:item.soundfile];
			i++;
        }     		
		self.isTouchEnabled = YES;	
	}
	return self;
}

- (void)registerWithTouchDispatcher {
    [[CCTouchDispatcher sharedDispatcher] addTargetedDelegate:self priority:0 swallowsTouches:YES];
}

// on "dealloc" you need to release all your retained objects
- (void) dealloc {
	// in case you have something to dealloc, do it in this method
	// in this particular example nothing needs to be released.
	// cocos2d will automatically release all the children (Label)
	[inventory release];
	inventory = nil;
	
	// don't forget to call "super dealloc"
	[super dealloc];
}

// select the touched sprite
- (void) selectSpriteForTouch:(CGPoint)touchLocation {
    Item* newSprite = nil;
    for (Item* sprite in currentTheme.items) {
        if (CGRectContainsPoint(sprite.boundingBox, touchLocation)) {            
            newSprite = sprite;
            break;
        }
    }
	
    if (newSprite != selSprite) {
        [selSprite stopAllActions];
        [selSprite runAction:[CCRotateTo actionWithDuration:0.1 angle:0]];
		if (newSprite != nil) {
			CCRotateTo* rotLeft = [CCRotateBy actionWithDuration:0.1 angle:-4.0];
			CCRotateTo* rotCenter = [CCRotateBy actionWithDuration:0.1 angle:0.0];
			CCRotateTo* rotRight = [CCRotateBy actionWithDuration:0.1 angle:4.0];
			CCSequence* rotSeq = [CCSequence actions:rotLeft, rotCenter, rotRight, rotCenter, nil];
			[newSprite runAction:[CCRepeatForever actionWithAction:rotSeq]];     
			[[SimpleAudioEngine sharedEngine] playEffect:newSprite.soundfile];
		}
        selSprite = newSprite;
    }
}

- (BOOL) ccTouchBegan:(UITouch*)touch withEvent:(UIEvent*)event {    
    CGPoint touchLocation = [self convertTouchToNodeSpace:touch];
    [self selectSpriteForTouch:touchLocation];      
    return TRUE;    
}

- (void)panForTranslation:(CGPoint)translation {    
    if (selSprite) {
        CGPoint newPos = ccpAdd(selSprite.position, translation);
        selSprite.position = newPos;
    }
}

- (void)ccTouchMoved:(UITouch*)touch withEvent:(UIEvent*)event {       
    CGPoint touchLocation = [self convertTouchToNodeSpace:touch];
	
    CGPoint oldTouchLocation = [touch previousLocationInView:touch.view];
    oldTouchLocation = [[CCDirector sharedDirector] convertToGL:oldTouchLocation];
    oldTouchLocation = [self convertToNodeSpace:oldTouchLocation];
	
    CGPoint translation = ccpSub(touchLocation, oldTouchLocation);    
    [self panForTranslation:translation];    
}

@end
