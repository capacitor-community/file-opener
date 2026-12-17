# The bridge loads this class by name and invokes open through reflection.
-keep class com.ryltsov.alex.plugins.file.opener.FileOpenerPlugin {
    public <init>();
    @com.getcapacitor.PluginMethod public <methods>;
}
