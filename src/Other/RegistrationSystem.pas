unit RegistrationSystem;


interface

uses
  System.SysUtils, IdHashMessageDigest;

function GenerateRegistrationKey(const UserName: string): string;
function ValidateRegistrationKey(const UserName, RegistrationKey: string): Boolean;

implementation

function GenerateRegistrationKey(const UserName: string): string;
var
  MD5: TIdHashMessageDigest5;
  Hash: string;
begin
  // Create a hash instance
  MD5 := TIdHashMessageDigest5.Create;
  try
    // Concatenate the user name with a secret salt (do not disclose this salt)
    Hash := MD5.HashStringAsHex(UserName + '(Le#1FT<KzLp,B1QS)(k');
    // Format the hash into groups for readability (this example takes the first 16 characters)
    Result := Format('%s-%s-%s-%s', [
      Copy(Hash, 1, 4),
      Copy(Hash, 5, 4),
      Copy(Hash, 9, 4),
      Copy(Hash, 13, 4)
    ]);
  finally
    MD5.Free;
  end;
end;

function ValidateRegistrationKey(const UserName, RegistrationKey: string): Boolean;
begin
  // Generate what the valid key should be, and compare
  Result := GenerateRegistrationKey(UserName) = RegistrationKey;
end;

end.
