//
//  CCSprite+Extras.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/26/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "CCSprite+Extras.h"


@implementation CCSprite (Extras)

@dynamic width, height;

-(CGFloat) width {
    return [self boundingBox].size.width;
}

-(CGFloat) height {
    return [self boundingBox].size.height;
}

@end
