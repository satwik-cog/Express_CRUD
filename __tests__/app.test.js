const request = require('supertest');
const app = require('../app');

describe('Express CRUD App', () => {
    describe('GET /', () => {
        it('should return 200 and render user index page', async () => {
            const res = await request(app).get('/');
            expect(res.status).toBe(200);
            expect(res.text).toContain('user_index page');
        });
    });

    describe('GET /frontend', () => {
        it('should return 200 and render frontend page', async () => {
            const res = await request(app).get('/frontend');
            expect(res.status).toBe(200);
            expect(res.text).toContain('hello there!');
        });
    });

    describe('GET /add', () => {
        it('should return 200 and render add user form', async () => {
            const res = await request(app).get('/add');
            expect(res.status).toBe(200);
            expect(res.text).toContain('create user page');
            expect(res.text).toContain('<form');
        });
    });

    describe('POST /save', () => {
        it('should create a user and redirect to /', async () => {
            const res = await request(app)
                .post('/save')
                .type('form')
                .send({ name: 'Test User', email: 'test@example.com', phone_no: '1234567890' });
            expect(res.status).toBe(302);
            expect(res.headers.location).toBe('/');
        });
    });

    describe('GET /edit/:userId', () => {
        it('should return 200 and render edit page for existing user', async () => {
            // First create a user
            await request(app)
                .post('/save')
                .type('form')
                .send({ name: 'Edit User', email: 'edit@example.com', phone_no: '9999999999' });

            // Get the user list to find the user id
            const listRes = await request(app).get('/');
            const match = listRes.text.match(/edit\/(\d+)/);
            expect(match).not.toBeNull();
            const userId = match[1];

            const res = await request(app).get(`/edit/${userId}`);
            expect(res.status).toBe(200);
            expect(res.text).toContain('edit user page');
        });
    });

    describe('POST /update', () => {
        it('should update a user and redirect to /', async () => {
            // Create a user first
            await request(app)
                .post('/save')
                .type('form')
                .send({ name: 'Update User', email: 'update@example.com', phone_no: '1111111111' });

            // Get user id
            const listRes = await request(app).get('/');
            const match = listRes.text.match(/edit\/(\d+)/);
            const userId = match[1];

            const res = await request(app)
                .post('/update')
                .type('form')
                .send({ id: userId, name: 'Updated User', email: 'updated@example.com', phone_no: '2222222222' });
            expect(res.status).toBe(302);
            expect(res.headers.location).toBe('/');
        });
    });

    describe('GET /delete/:userId', () => {
        it('should delete a user and redirect to /', async () => {
            // Create a user to delete
            await request(app)
                .post('/save')
                .type('form')
                .send({ name: 'Delete User', email: 'delete@example.com', phone_no: '3333333333' });

            // Get user id
            const listRes = await request(app).get('/');
            const match = listRes.text.match(/edit\/(\d+)/);
            const userId = match[1];

            const res = await request(app).get(`/delete/${userId}`);
            expect(res.status).toBe(302);
            expect(res.headers.location).toBe('/');
        });
    });
});
