//
//  HelloWorldLayer.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

#import "cocos2d.h"
#import "LayerDelegate.h"

@class Item;
@class Inventory;

/**
 The main Patatone layer.
 */
@interface PatatoneLayer : CCLayerColor <LayerDelegate> {
	CCSpriteBatchNode* itemsNode;
	CCSpriteBatchNode* charactersNode;
	Inventory* inventory;
	
	CCSprite* background;
	Item* character;
	Item* selSprite;
	
	BOOL ipad;
}

@property (nonatomic, retain) CCSpriteBatchNode* itemsNode;

// returns a CCScene that contains the PatatoneLayer as the only child
+ (CCScene*) scene;

@end
