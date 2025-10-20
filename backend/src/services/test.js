const bcrypt = require('bcrypt');

async function asyncTest() {
    password = 'admin1234'
    const hashedPassword = await bcrypt.hash(password, 10);
    console.log(hashedPassword)
}

asyncTest()

