-- +goose Up
-- +goose StatementBegin
-- Allow any number of OIDC users while keeping a single password user, so
-- concurrent requests to create-first-user still cannot create two accounts.
DROP INDEX IF EXISTS users_single_user_invariant_idx;

CREATE UNIQUE INDEX users_single_password_user_idx ON users ((true))
WHERE oidc_provider IS NULL;
-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin
DROP INDEX IF EXISTS users_single_password_user_idx;
-- +goose StatementEnd
