//
//  XmlParser+GDataXML.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/27/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "XmlParser.h"
#import "GDataXMLNode.h"

/**
 Category for support of Google's Data XML framework.
 */
@interface XmlParser (GDataXML)

/// Load an XML document.
+ (GDataXMLDocument*) loadDocument:(NSString*)fileName;

/// Read element value at given xpath.
- (NSString*) getElementValueForXPath:(NSString*)xpath withElement:(GDataXMLElement*)element;

/// Read element at given xpath.
- (GDataXMLElement*) getElementForXPath:(NSString*)xpath withElement:(GDataXMLElement*)element;

/// Read element value with given name.
- (NSString*) getElementValue:(NSString*)name withElement:(GDataXMLElement*)element;

/// Read element at with given name.
- (GDataXMLElement*) getElement:(NSString*)name withElement:(GDataXMLElement*)element;

/// Read attribute value.
- (NSString*) getAttribute:(NSString*)name withElement:(GDataXMLElement*)element;

@end
