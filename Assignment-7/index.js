const db = require('./db');
const users = require('./users');
const courses = require('./courses');
const modules = require('./modules');

async function main() {
    try {
        await db.query('SELECT 1');
        console.log('Database connected successfully');

        console.log('Users:', await users.getAllUsers());
        console.log('Courses:', await courses.getAllCourses());
        console.log('Modules:', await modules.getAllModules());

        // Example calls: remove // to run one at a time
        // console.log(await users.createUser('Asha', 'asha@example.com', 'demo123', '9876543210', 'Teacher', 'Trainer'));
        // console.log(await courses.createCourse('JavaScript', 'JS basics', '2026-01-01', '2026-03-01', 40));
        // console.log(await modules.createModule(1, 'DOM', 'DOM manipulation', 8));
        // console.log(await users.getUserById(1));
        // console.log(await users.getUserByEmail('asha@example.com'));
        // console.log(await courses.getCourseById(1));
        // console.log(await courses.getCoursesByStatus('Active'));
        // console.log(await modules.getModuleById(1));
        // console.log(await modules.getModulesByCourse(1));
        // console.log(await users.updateUser(1, 'Asha Patil', '9876543210', 'Senior Teacher'));
        // console.log(await courses.updateCourse(1, 'JavaScript', 'JS and DOM', '2026-01-01', '2026-03-01', 45));
        // console.log(await modules.updateModule(1, 'DOM', 'Events and DOM', 10));
        // console.log(await users.updateUserStatus(1, 'Inactive'));
        // console.log(await courses.updateCourseStatus(1, 'Inactive'));
        // console.log(await modules.updateModuleStatus(1, 'Inactive'));
        // console.log(await users.deleteUser(1));
        // console.log(await modules.deleteModule(1));
        // console.log(await courses.deleteCourse(1));
    } catch (error) {
        console.log('Error:', error.message);
        process.exitCode = 1;
    } finally {
        await db.end();
    }
}

main();
