//
//  Inventory.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>

@class InventoryCharacter;
@class InventoryTheme;

/**
 Contains the list of the available Patatone characters and themes,
 and the currently loaded ones.
 */
@interface Inventory : NSObject {
	NSArray* characterList;
	NSArray* themeList;
	
	NSInteger currentCharacter;
	NSInteger currentTheme;
	
	InventoryCharacter* character;
	InventoryTheme* theme;
}

@property (nonatomic, retain) NSArray* characterList;
@property (nonatomic, retain) NSArray* themeList;
@property (nonatomic, readonly) NSInteger currentCharacterId;
@property (nonatomic, readonly) NSInteger currentThemeId;
@property (nonatomic, readonly) NSString* currentCharacter;
@property (nonatomic, readonly) NSString* currentTheme;
@property (nonatomic, retain) InventoryCharacter* character;
@property (nonatomic, retain) InventoryTheme* theme;

/// Set the current theme.
//- (void) loadTheme:(NSString*)index;
- (void) loadTheme:(NSInteger)index;

// Set the current character.
- (void) loadCharacter:(NSInteger)index;

@end
