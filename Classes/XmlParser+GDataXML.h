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
+ (GDataXMLDocument*) loadDocument:(NSString*)filePath;

/// Read attribute value.
+ (NSString*) getAttribute:(NSString*)name forElement:(GDataXMLElement*)element;

/// Read element value.
+ (NSString*) getValue:(NSString*)name forElement:(GDataXMLElement*)element;

@end
