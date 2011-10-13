//
//  InventoryTest.m
//  Patatone
//
//  Created by Paolo D'Apice on 10/10/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <SenTestingKit/SenTestingKit.h>

#import "Inventory.h"
#import "InventoryObjects.h"

@interface InventoryTest : SenTestCase {
	Inventory* inventory;
}

- (void) printInventoryObjects:(NSArray*)array;
- (void) printInventoryObject:(InventoryObject*)object;

@end


@implementation InventoryTest

- (void) setUp {
	inventory = [[Inventory new] autorelease];
}

static const NSString* FIRST_THEME = @"boy";
static const NSString* FIRST_CHAR = @"potato";

- (void) testInit {
	STAssertNotNil(inventory, nil);
	
	STAssertNotNil(inventory.characterList, nil);
	STAssertNotNil(inventory.themeList, nil);
	
	STAssertEquals((NSInteger)0, inventory.currentCharacter, nil);
	STAssertEquals((NSInteger)0, inventory.currentTheme, nil);
	STAssertTrue([FIRST_CHAR isEqualToString:inventory.currentCharacterName], nil);
	STAssertTrue([FIRST_THEME isEqualToString:inventory.currentThemeName], nil);
	
	[self printInventoryObjects:inventory.characterList];
	[self printInventoryObjects:inventory.themeList];
}

- (void) testLoadTheme {
	NSUInteger index = 0;
	for (InventoryObject* o in inventory.themeList) {
		[inventory loadTheme:index];
		STAssertNotNil(inventory.theme, nil);
		STAssertTrue([o.name isEqualToString:inventory.currentThemeName], o.name);
		index++;
	}
}

- (void) testLoadCharacter {
	NSUInteger index = 0;
	for (InventoryObject* o in inventory.characterList) {
		[inventory loadCharacter:index];
		STAssertNotNil(inventory.character, nil);
		STAssertTrue([o.name isEqualToString:inventory.currentCharacterName], o.name);
		index++;
	}
}


#pragma mark Utilities

- (void) printInventoryObjects:(NSArray*)array {
	for (InventoryObject* object in array) {
		[self printInventoryObject:object];
	}
}
		
- (void) printInventoryObject:(InventoryObject*)object {
	NSLog(@"%@: %@ (%@)", object.class, object.name, object.onlyLite ? @"lite" : @"no lite");
}

@end
