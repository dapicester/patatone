//
//  Inventory.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>

/**
 Contains all the available items and backgrounds.
 */
@interface Inventory : NSObject {
	NSMutableArray* items;
	NSMutableArray* backgrounds;
}

@property (nonatomic, retain) NSMutableArray* items;
@property (nonatomic, retain) NSMutableArray* backgrounds;

@end
