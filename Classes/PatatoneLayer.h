//
//  HelloWorldLayer.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//


// When you import this file, you import all the cocos2d classes
#import "cocos2d.h"

@class Item;
@class Inventory;

// PatatoneLayer
@interface PatatoneLayer : CCLayerColor {
	CCSpriteBatchNode* batchNode;
	Inventory* inventory;
	CCSprite* background;
	Item* selSprite;
	BOOL ipad;
}

// returns a CCScene that contains the PatatoneLayer as the only child
+ (CCScene*) scene;

@end
