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

- (void) testInit {
	STAssertNotNil(inventory, nil);
	
	STAssertNotNil(inventory.characterList, nil);
	STAssertNotNil(inventory.themeList, nil);
	
	STAssertEquals((NSInteger)0, inventory.currentCharacterId, nil);
	STAssertEquals((NSInteger)0, inventory.currentThemeId, nil);
	STAssertTrue([inventory.currentCharacter isEqualToString:@"potato"], nil);
	STAssertTrue([inventory.currentTheme isEqualToString:@"default"], nil);
	
	[self printInventoryObjects:inventory.characterList];
	[self printInventoryObjects:inventory.themeList];
}

- (void) testLoadTheme {
	[inventory loadTheme:0];
	
	STAssertNotNil(inventory.theme, nil);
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
