//
//  HelloWorldLayer.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

#import "cocos2d.h"
#import "LayerDelegate.h"

@class Inventory;
@class Theme;
@class Item;

/**
 The main Patatone layer.
 */
@interface PatatoneLayer : CCLayerColor <LayerDelegate> {
	Inventory* inventory;
	
	CCSpriteBatchNode* itemsNode;
	//CCSprite* background; // TODO: cornicetta per le foto
	Item* character;
	Theme* theme;
	
	Item* selSprite;
}

@property (nonatomic, retain) Inventory* inventory;
@property (nonatomic, retain) Item* character;
@property (nonatomic, retain) Theme* theme;

// returns a CCScene that contains the PatatoneLayer as the only child
+ (CCScene*) scene;

@end
