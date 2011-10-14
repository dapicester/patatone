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

@property (nonatomic, readonly) NSInteger currentCharacter;
@property (nonatomic, readonly) NSInteger currentTheme;
@property (nonatomic, readonly) NSString* currentCharacterName;
@property (nonatomic, readonly) NSString* currentThemeName;
@property (nonatomic, readonly, retain) InventoryCharacter* character;
@property (nonatomic, readonly, retain) InventoryTheme* theme;

/// Access the shared instance.
+ (Inventory*) sharedInstance;

/// Set the current theme.
- (void) loadTheme:(NSInteger)index;

// Set the current character.
- (void) loadCharacter:(NSInteger)index;

@end
