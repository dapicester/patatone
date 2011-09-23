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
@class Theme;
@class Inventory;

/**
 The main Patatone layer.
 */
@interface PatatoneLayer : CCLayerColor {
	//CCSpriteBatchNode* batchNode;
	Inventory* inventory;
	Theme* currentTheme;
	
	CCSprite* background;
	Item* character;
	Item* selSprite;
	
	BOOL ipad;
}

// returns a CCScene that contains the PatatoneLayer as the only child
+ (CCScene*) scene;

@end
