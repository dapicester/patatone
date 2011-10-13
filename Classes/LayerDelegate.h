//
//  LayerDelegate.h
//  Patatone
//
//  Created by Paolo D'Apice on 10/13/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <UIKit/UIKit.h>

/**
Delegate to the Patatone layer.
 */
@protocol LayerDelegate

// Load the character at the given index.
- (void) loadCharacter:(NSInteger)index;

// Load the item set at the given index.
- (void) loadItems:(NSInteger)index;

// Move items to the initial position.
- (void) orderItems; 

@end
