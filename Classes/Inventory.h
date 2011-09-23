//
//  Inventory.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>

/**
 Contains all the available Patatone themes.
 */
@interface Inventory : NSObject {
	NSMutableArray* themes;
}

@property (nonatomic, retain) NSMutableArray* themes;

@end
