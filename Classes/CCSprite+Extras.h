//
//  CCSprite+Extras.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/26/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "CCSprite.h"


/**
 Useful methods to have in CCSprite.
 */
@interface CCSprite (Extras)

- (CGFloat) width;
- (CGFloat) height;

@property (nonatomic, readonly) CGFloat width;
@property (nonatomic, readonly) CGFloat height;

@end
