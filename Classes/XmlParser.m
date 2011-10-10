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
/*
/// Load background into theme.
- (void) loadBackgroundFrom:(GDataXMLElement*)rootElement into:(Theme*)theme;

/// Load character into theme.
- (void) loadCharacterFrom:(GDataXMLElement*)rootElement into:(Theme*)theme;
 */
/// Load items into theme.
- (void) loadItemsFrom:(GDataXMLElement*)element into:(InventoryTheme*)theme;

/// Read item/character position.
- (CGPoint) getPositionForElement:(GDataXMLElement*)element;

@end

#pragma mark -
#pragma mark XmlParser Implementation

static NSString* INDEX_FILE = @"Patatone";

/// The singleton
static XmlParser* instance;


@implementation XmlParser

@synthesize indexDoc;


- (NSArray*) characterList {
	NSMutableArray* retval = [[NSMutableArray new] autorelease];
	
	// read characters
	NSArray* characters = [indexDoc.rootElement nodesForXPath:@"//Patatone/characters/character" error:nil];	
	for (GDataXMLElement* theme in characters) {
		NSString* name = [self getAttribute:@"name" withElement:theme];
		if (name == nil) {
			continue;
		}
		
		NSString* lite = [self getAttribute:@"lite" withElement:theme];
		
		// add character to the list
		InventoryObject* ic = [[InventoryObject new] autorelease];
		ic.name = name;
		ic.onlyLite = [lite boolValue];
		//if (ic.onlyLite) NSLog(@"%@ is lite only!", name);
		
		[retval addObject:ic];
	}
	NSLog(@"found (%d) characters", retval.count);
	
	return [NSArray arrayWithArray:retval];
}

- (NSArray*) themeList {
	NSMutableArray* retval = [[NSMutableArray new] autorelease];
	
	// read themes
	NSArray* themes = [indexDoc.rootElement nodesForXPath:@"//Patatone/themes/theme" error:nil];	
	for (GDataXMLElement* theme in themes) {
		NSString* name = [self getAttribute:@"name" withElement:theme];
		if (name == nil) {
			continue;
		}
		
		NSString* lite = [self getAttribute:@"lite" withElement:theme];
		
		// add theme to the list
		InventoryObject* it = [[InventoryObject new] autorelease];
		it.name = name;
		it.onlyLite = [lite boolValue];
		//if (it.onlyLite) NSLog(@"%@ is lite only!", name);
		
		[retval addObject:it];
	}
	NSLog(@"found (%d) themes", retval.count);
	
	return [NSArray arrayWithArray:retval];
}

- (InventoryTheme*) loadTheme:(InventoryObject*)otheme {
	NSLog(@"loading theme \"%@\" from XML ...", otheme.name);
	
	// load XML theme document
	GDataXMLDocument* doc = [XmlParser loadDocument:otheme.name];
	
	// load theme
	InventoryTheme* theme = [[InventoryTheme new] autorelease];
	theme.name = otheme.name;
	theme.onlyLite = otheme.onlyLite;
	[self loadItemsFrom:doc.rootElement into:theme];
	
	[doc release];
	return theme;
}
/*
- (void) loadBackgroundFrom:(GDataXMLElement*)rootElement into:(Theme*)theme {
	GDataXMLElement* bg = [self getElementForXPath:@"//Patatone/theme/background" withElement:rootElement];
	
	NSString* name = [self getAttribute:@"name" withElement:bg];
	NSString* image = [self getElementValue:@"image" withElement:bg];
	NSLog(@"loading background: %@ ...", name);
	
	CCSprite* background = [CCSprite spriteWithFile:image];
	NSAssert(background != nil, @"background is nil!");
	
	theme.background = background;
	NSLog(@"loaded background: %@ (%@)", name, image);
}


- (void) loadCharacterFrom:(GDataXMLElement*)rootElement into:(Theme*)theme {
	GDataXMLElement* ch = [self getElementForXPath:@"//Patatone/theme/character" withElement:rootElement];
	
	NSString* name = [self getAttribute:@"name" withElement:ch];
	NSString* image = [self getElementValue:@"image" withElement:ch];
	NSString* sound = [self getElementValue:@"sound" withElement:ch];
	CGPoint position = [self getPositionForElement:ch];
	NSLog(@"loading character: %@ ...", name);
	
	Item* character = [Item itemWithName:image sound:sound];
	NSAssert(character != nil, @"character is nil!");
	
	character.initialPosition = position;
	theme.character = character;
	NSLog(@"loaded character: %@ (%@, %@) [%.f,%.f]", name, image, sound, position.x, position.y);
}
*/

- (void) loadItemsFrom:(GDataXMLElement*)element into:(InventoryTheme*)theme {
	NSArray* nodes = [element nodesForXPath:@"//Patatone/theme/itemset/item" error:nil];
	for (GDataXMLElement* current in nodes) {
		InventoryItem* item = [InventoryItem new];
		item.name = [self getAttribute:@"name" withElement:current];
		item.imageFile = [self getElementValue:@"image" withElement:current];
		item.soundFile = [self getElementValue:@"sound" withElement:current];
		item.position = [self getPositionForElement:current];
		NSLog(@"read item: %@ (%@, %@) [%.f,%.f]", item.name, item.imageFile, item.soundFile, item.position.x, item.position.y);
		
		// add item to theme
		[theme.items addObject:item];
	}	
	NSLog(@"read (%d) items for theme \"%@\"", theme.items.count, theme.name);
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
			NSAssert(instance.indexDoc != nil, @"Error loading index file");
        }
    }
    return instance;
}

+ (id) allocWithZone:(NSZone*)zone {	
	return [[self sharedInstance]retain];	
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
	[super dealloc];
}


@end
