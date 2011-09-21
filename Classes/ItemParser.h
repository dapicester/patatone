//
//  ItemParser.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Inventory;

/**
 Load the available items from the XML file 
 and store them into an Inventory class.
 */
@interface ItemParser : NSObject 
+ (Inventory*) loadItems;
@end
