//
//  HelloWorldLayer.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

#import "cocos2d.h"

@class Inventory;
@class Theme;
@class Item;

/**
 The main Patatone layer.
 */
@interface PatatoneLayer : CCLayerColor {
	Inventory* inventory;
	
	CCSpriteBatchNode* itemsNode;
	CCSpriteBatchNode* charactersNode;
	
	CCSprite* background;
	Item* character;
	Theme* theme;
	
	Item* selSprite;
}

// returns a CCScene that contains the PatatoneLayer as the only child
+ (CCScene*) scene;

@end
