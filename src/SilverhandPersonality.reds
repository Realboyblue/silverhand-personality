// Preferences only. The game retains all AutoDrive and input behaviour.
public class SilverhandPersonalityPreferences extends IScriptable {
  @runtimeProperty("ModSettings.mod", "Johnny Takes the Wheel")
  @runtimeProperty("ModSettings.displayName", "Johnny commentary")
  @runtimeProperty("ModSettings.description", "Allow Johnny to react to AutoDrive trips.")
  public let enabled: Bool = true;

  @runtimeProperty("ModSettings.mod", "Johnny Takes the Wheel")
  @runtimeProperty("ModSettings.displayName", "Johnny voice")
  @runtimeProperty("ModSettings.description", "Use short lines from the installed voice pack when available.")
  public let voice: Bool = true;

  @runtimeProperty("ModSettings.mod", "Johnny Takes the Wheel")
  @runtimeProperty("ModSettings.displayName", "Text quips")
  @runtimeProperty("ModSettings.description", "Use English text for events without voice playback, including the first-attack exchange.")
  public let captions: Bool = true;
}
