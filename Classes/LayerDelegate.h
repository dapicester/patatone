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
- (void) reloadCharacter;

// Load the item set at the given index.
- (void) reloadItemSet;

// Move items to the initial position.
- (void) reorderItemSet; 

@end
