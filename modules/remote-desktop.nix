
{
  pkgsUnstable,
  ...
}: {
  # Remote desktop client
  environment.systemPackages = [
    pkgsUnstable.rustdesk-flutter
  ];
}

