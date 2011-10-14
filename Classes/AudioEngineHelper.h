//
//  AudioEngineHelper.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/28/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <UIKit/UIKit.h>


/**
 Delegate to the actual audio engine.
 */
@interface AudioEngineHelper


/// Initialize the audio engine (e.g. preload data).
+ (void) initialize;

/// Enable sound effects playback.
+ (void) enableSounds;

/// Disable sound effects playback.
+ (void) disableSounds;

/// Start background music.
+ (void) startBackgroundMusic;

/// Stop background music.
+ (void) stopBackgroundMusic;

// Set background music volume.
+ (void) setMusicVolume:(float)volume;

/// Get the background music volume.
+ (float) musicVolume;


@end
