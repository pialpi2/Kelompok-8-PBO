export class CreateAdminDto {
  userId: number;
  permissions?: Record<string, any>;
}
