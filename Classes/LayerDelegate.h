//
//  LayerDelegate.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/27/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <UIKit/UIKit.h>

@class CCSpriteBatchNode;

/**
 Delegate protocol for cocos2d layer.
 */
@protocol LayerDelegate
- (void) setThemeBatchNode:(CCSpriteBatchNode*)node;
@end
