//
//  XmlParserTestCase.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/23/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <SenTestingKit/SenTestingKit.h>

#import "XmlParser.h"
#import "XmlParser+GDataXML.h"

#import "Inventory.h"
#import "Theme.h"

@interface XmlParserTestCase : SenTestCase 
@end

@implementation XmlParserTestCase

- (void) testLoadDocument {
	NSString* ok = @"/Users/paolo/Projects/Patatone/Resources/Themes.xml";
	GDataXMLDocument* ok_doc = [[XmlParser loadDocument:ok] autorelease];
	STAssertTrue(ok_doc != nil, nil);
	
	NSString* ko = @"/Users/paolo/Projects/Patatone/Resources/Pippo.xml";
	GDataXMLDocument* ko_doc = [[XmlParser loadDocument:ko] autorelease];
	STAssertTrue(ko_doc == nil, nil);
}

- (void) testGetThemeList {
	NSArray* list = [XmlParser getThemeList];
	STAssertTrue(list.count > 0, nil);
}

/*
- (void) testParser {
	Inventory* inventory = [XmlParser loadData];
	STAssertTrue(inventory.themes.count == 1, @"Theme not loaded");
}
 */

@end
