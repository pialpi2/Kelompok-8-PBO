export class CreateUserDto {
  name?: string;
  email?: string;
  phone?: string;
  password: string; // nanti di-hash → password_hash
  isAnonymous?: boolean;
}
