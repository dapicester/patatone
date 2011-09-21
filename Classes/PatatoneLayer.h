//
//  HelloWorldLayer.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//


// When you import this file, you import all the cocos2d classes
#import "cocos2d.h"

@class PItem;

// PatatoneLayer
@interface PatatoneLayer : CCLayerColor {
	CCSpriteBatchNode* batchNode;
	PItem* background;
	PItem* selSprite;
	NSMutableArray* movableSprites;
}

// returns a CCScene that contains the PatatoneLayer as the only child
+ (CCScene*) scene;

@end
