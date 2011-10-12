//
//  ItemParser.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "XmlParser.h"
#import "XmlParser+GDataXML.h"

#import "InventoryObjects.h"

#import "GDataXMLNode.h"
#import <CoreGraphics/CGGeometry.h>

#pragma mark XmlParser Extension

@interface XmlParser()

/// Load items into theme.
- (void) loadItemsFrom:(GDataXMLElement*)element into:(InventoryTheme*)theme;

/// Read item/character position.
- (CGPoint) getPositionForElement:(GDataXMLElement*)element;

@end


#pragma mark -
#pragma mark XmlParser Implementation

static NSString* INDEX_FILE = @"Patatone";
static NSString* CHARACTERS_FILE = @"characters";

/// The singleton
static XmlParser* instance;


@implementation XmlParser

@synthesize indexDoc;
@synthesize charactersDoc;


- (NSArray*) characterList {
	NSMutableArray* retval = [[NSMutableArray new] autorelease];
	
	// read characters
	NSArray* characters = [indexDoc.rootElement nodesForXPath:@"//Patatone/characters/character" error:nil];
	int lite = 0;
	for (GDataXMLElement* c in characters) {
		InventoryObject* ic = [[InventoryObject new] autorelease];
		
		ic.name = [self getAttribute:@"name" withElement:c];
		ic.onlyLite = [self getAttribute:@"lite" withElement:c].boolValue;
		//ic.position = [self getPositionForElement:c];
		if (ic.onlyLite) {
			//NSLog(@"%@ is lite only!", ic.name);
			lite++;
		}
		
		[retval addObject:ic];
	}
	NSLog(@"XmlParser: found (%d) characters, (%d) lite", retval.count, lite);
	
	return [NSArray arrayWithArray:retval];
}


- (NSArray*) themeList {
	NSMutableArray* retval = [[NSMutableArray new] autorelease];
	
	// read themes
	NSArray* themes = [indexDoc.rootElement nodesForXPath:@"//Patatone/themes/theme" error:nil];
	int lite = 0;
	for (GDataXMLElement* theme in themes) {
		InventoryObject* it = [[InventoryObject new] autorelease];
		
		it.name = [self getAttribute:@"name" withElement:theme];
		it.onlyLite = [self getAttribute:@"lite" withElement:theme].boolValue;
		if (it.onlyLite) {
			//NSLog(@"%@ is lite only!", it.name);
			lite++;
		}
		
		[retval addObject:it];
	}
	NSLog(@"XmlParser: found (%d) themes, (%d) lite", retval.count, lite);
	
	return [NSArray arrayWithArray:retval];
}


- (InventoryCharacter*) loadCharacter:(InventoryObject*)object {
	NSLog(@"XmlParser: loading character '%@' from XML ...", object.name);
	
	// load character
	NSString* xpath = [NSString stringWithFormat:@"//Patatone/characters/character[@name='%@']", object.name];
	NSArray* characters = [charactersDoc.rootElement nodesForXPath:xpath error:nil];
	NSAssert(characters.count == 1, nil);
	GDataXMLElement* node = [characters objectAtIndex:0];
	
	InventoryCharacter* character = [[InventoryCharacter new] autorelease];
	character.name = [self getAttribute:@"name" withElement:node];
	character.position = [self getPositionForElement:node];
	
	return character;
}


- (InventoryTheme*) loadTheme:(InventoryObject*)object {
	NSLog(@"XmlParser: loading theme '%@' from XML ...", object.name);
	
	// load XML theme document
	GDataXMLDocument* doc = [XmlParser loadDocument:object.name];
	
	// load theme
	InventoryTheme* theme = [[InventoryTheme new] autorelease];
	theme.name = object.name;
	[self loadItemsFrom:doc.rootElement into:theme];
	
	[doc release];
	return theme;
}


- (void) loadItemsFrom:(GDataXMLElement*)element into:(InventoryTheme*)theme {
	NSArray* nodes = [element nodesForXPath:@"//Patatone/theme/itemset/item" error:nil];
	for (GDataXMLElement* current in nodes) {
		InventoryItem* item = [[InventoryItem new] autorelease];
		item.name = [self getAttribute:@"name" withElement:current];
		item.imageFile = [self getElementValue:@"image" withElement:current];
		item.soundFile = [self getElementValue:@"sound" withElement:current];
		item.position = [self getPositionForElement:current];
		//NSLog(@"XmlParser: read item: %@ (%@, %@) [%.f,%.f]", item.name, item.imageFile, item.soundFile, item.position.x, item.position.y);
		
		// add item to theme
		[theme.items addObject:item];
	}	
	NSLog(@"XmlParser: read (%d) items for theme '%@'", theme.items.count, theme.name);
}


- (CGPoint) getPositionForElement:(GDataXMLElement*)element {
	GDataXMLElement* position = [self getElement:@"position" withElement:element];
	
	NSString* px = [self getAttribute:@"x" withElement:position];
	NSString* py = [self getAttribute:@"y" withElement:position];
	
	if (px != nil && py != nil) {
		return CGPointMake(px.floatValue, py.floatValue);
	}
	return CGPointZero;
}


#pragma mark -
#pragma mark Singleton Methods

+ (XmlParser*) sharedInstance {
	@synchronized (self) {
        if (instance == nil) {
            instance = [[super allocWithZone:NULL] init];
            
			instance.indexDoc = [self loadDocument:INDEX_FILE];
			NSAssert(instance.indexDoc != nil, @"XmlParser: Error loading index file");
			
			instance.charactersDoc = [self loadDocument:CHARACTERS_FILE];
			NSAssert(instance.charactersDoc != nil, @"XmlParser: Error loading characters file");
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
	[indexDoc release];
	[charactersDoc release];
	[super dealloc];
}


@end
