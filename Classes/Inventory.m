//
//  Inventory.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "Inventory.h"

#import "InventoryObjects.h"
#import "XmlParser.h"


/// Extension setting readwrite properties.
@interface Inventory ()
@property (nonatomic) NSInteger currentCharacter;
@property (nonatomic) NSInteger currentTheme;
@property (nonatomic, retain) InventoryCharacter* character;
@property (nonatomic, retain) InventoryTheme* theme;
@end


@implementation Inventory

@synthesize characterList;
@synthesize themeList;
@synthesize currentCharacter;
@synthesize currentTheme;
@synthesize character;
@synthesize theme;

- (NSString*) currentCharacterName {
	InventoryObject* o = [characterList objectAtIndex:currentCharacter];
	return [NSString stringWithString:o.name];
}

- (NSString*) currentThemeName {
	InventoryObject* o = [themeList objectAtIndex:currentTheme];
	return [NSString stringWithString:o.name];
}


#pragma mark -
#pragma mark Inventory implementation

- (void) loadTheme:(NSInteger)index {
	self.theme = [[XmlParser sharedInstance] loadTheme:[themeList objectAtIndex:index]];
	self.currentTheme = index;
	NSLog(@"Inventory: loaded theme '%@' (%d)", self.currentThemeName, self.currentTheme);
}


- (void) loadCharacter:(NSInteger)index {
	self.character = [[XmlParser sharedInstance] loadCharacter:[characterList objectAtIndex:index]];
	self.currentCharacter = index;
	NSLog(@"Inventory: loaded character '%@' (%d)", self.currentCharacterName, self.currentCharacter);
}


#pragma mark -
#pragma mark Singleton Methods

/// The singleton.
static Inventory* instance;

+ (Inventory*) sharedInstance {
	@synchronized (self) {
        if (instance == nil) {
			instance = [[super allocWithZone:NULL] init];
			
            // load inventory from XML
			XmlParser* parser = [XmlParser sharedInstance];
			instance.characterList = [parser characterList];
			instance.themeList = [parser themeList];
			
			// set the defaults
			[instance loadCharacter:0];
			[instance loadTheme:0];
			NSLog(@"Inventory: inventory loaded");
        }
    }
    return instance;
}

+ (id) allocWithZone:(NSZone*)zone {	
	return [[self sharedInstance] retain];	
}

- (id) copyWithZone:(NSZone*)zone {
    return self;	
}

- (id) retain {	
    return self;	
}

- (unsigned) retainCount {
    return NSUIntegerMax;  //denotes an object that cannot be released
}

- (void) release {
    //do nothing
}

- (id) autorelease {
    return self;	
}

- (void) dealloc {
	[characterList release];
	[themeList release];
	[character release];
	[theme release];
	[super dealloc];
}


@end
