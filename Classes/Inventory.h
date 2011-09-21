//
//  Inventory.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>

/// Contains all the available items
@interface Inventory : NSObject {
	NSMutableArray* items;
}

@property (nonatomic, retain) NSMutableArray* items;

@end
