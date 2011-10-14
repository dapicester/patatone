//
//  HelloWorldLayer.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

#import "cocos2d.h"
#import "LayerDelegate.h"

@class ItemSet;
@class CustomSprite;

/**
 The main Patatone layer.
 */
@interface PatatoneLayer : CCLayerColor <LayerDelegate> {
	CCSpriteBatchNode* itemsNode;
	
	//CCSprite* background; // TODO: cornicetta per le foto
	CustomSprite* character;
	ItemSet* items;
	
	CustomSprite* selSprite;
}

@property (nonatomic, retain) CustomSprite* character;
@property (nonatomic, retain) ItemSet* items;

// returns a CCScene that contains the PatatoneLayer as the only child
+ (CCScene*) scene;

@end
