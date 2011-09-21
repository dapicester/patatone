//
//  HelloWorldLayer.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//


#import "PatatoneLayer.h"
#import "PItem.h"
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
		// cache sprite frames and textures
		batchNode = [CCSpriteBatchNode batchNodeWithFile:@"PatatoneItems.png"];
		[self addChild:batchNode];
		[[CCSpriteFrameCache sharedSpriteFrameCache] addSpriteFramesWithFile:@"PatatoneItems.plist"];
		
		// ask director the the window size
		CGSize winSize = [[CCDirector sharedDirector] winSize];
	
		[CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_RGB565];
        background = [PItem itemWithImage:@"potato.png" sound:@"potato.wav"];
		// TODO: setup correct position
        background.anchorPoint = ccp(0,0);
        [self addChild:background];
        [CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_Default];
		
		// TODO: move these into a resource file (e.g. XML)
		NSArray* images = [NSArray arrayWithObjects:@"bow.png", @"left-eye.png", @"mouth.png", @"nose.png", @"right-eye.png", nil];  
		NSArray* sounds = [NSArray arrayWithObjects:@"bow.wav", @"eye.wav", @"mouth.wav", @"nose.wav", @"eye.wav", nil];  
		
		// setup sprites
		movableSprites = [[NSMutableArray alloc] init];
		for(int i = 0; i < images.count; ++i) {
            NSString* image = [images objectAtIndex:i];
			NSString* sound = [sounds objectAtIndex:i];
			
			PItem* item = [PItem itemWithImage:image sound:sound];
			// TODO: place into a grid
            float offsetFraction = ((float)(i+1))/(images.count+1);
            item.position = ccp(winSize.width * offsetFraction, winSize.height/2);
            
			[self addChild:item];
			[movableSprites addObject:item];
			[[SimpleAudioEngine sharedEngine] preloadEffect:sound];
        }     		
		
		// touch manager
		[[CCTouchDispatcher sharedDispatcher] addTargetedDelegate:self priority:0 swallowsTouches:YES];
	}
	return self;
}

// on "dealloc" you need to release all your retained objects
- (void) dealloc {
	// in case you have something to dealloc, do it in this method
	// in this particular example nothing needs to be released.
	// cocos2d will automatically release all the children (Label)
	[movableSprites release];
	movableSprites = nil;
	
	// don't forget to call "super dealloc"
	[super dealloc];
}

// select the touched sprite
- (void) selectSpriteForTouch:(CGPoint)touchLocation {
    PItem* newSprite = nil;
    for (PItem* sprite in movableSprites) {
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

/*
- (CGPoint)boundLayerPos:(CGPoint)newPos {
    CGSize winSize = [CCDirector sharedDirector].winSize;
    CGPoint retval = newPos;
    retval.x = MIN(retval.x, 0);
    retval.x = MAX(retval.x, -background.contentSize.width+winSize.width); 
    retval.y = self.position.y;
    return retval;
}
 */

- (void)panForTranslation:(CGPoint)translation {    
    if (selSprite) {
        CGPoint newPos = ccpAdd(selSprite.position, translation);
        selSprite.position = newPos;
    } 
/*
	else {
        CGPoint newPos = ccpAdd(self.position, translation);
        self.position = [self boundLayerPos:newPos];      
    } 
 */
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
