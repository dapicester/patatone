//
//  Inventory.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "LayerDelegate.h"

@class Theme;

/**
 Contains the list of the available Patatone themes
 and the current theme.
 */
@interface Inventory : NSObject {
	id<LayerDelegate> delegate;
	NSArray* themeList;
	Theme* theme;
}

@property (nonatomic, retain) NSArray* themeList;
@property (nonatomic, retain) Theme* theme;

- (id) initWithLayerDelegate:(id<LayerDelegate>)ldelegate;

/// Load the characters
- (void) loadCharacters;

/// Change the current theme.
- (void) changeTheme:(NSString*)name;

@end
