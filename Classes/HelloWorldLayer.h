//
//  HelloWorldLayer.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//


// When you import this file, you import all the cocos2d classes
#import "cocos2d.h"

// HelloWorldLayer
@interface HelloWorldLayer : CCLayerColor {
	CCSprite* background;
	CCSprite* selSprite;
	NSMutableArray* movableSprites;
}

// returns a CCScene that contains the HelloWorldLayer as the only child
+ (CCScene*) scene;

@end
