import { digitsOnly, integer, isbn13, money, string, trim } from './rules.js';

export const createBookSchema = {
  title:  { required: true,  check: string({ max: 200 }), transform: trim },
  author: { required: true,  check: string({ max: 100 }), transform: trim },
  isbn:   { required: true,  check: isbn13(), transform: digitsOnly },
  price:  { required: true,  check: money() },
  stock:  { required: false, check: integer({ min: 0, max: 100_000 }) },
};

export const updateBookSchema = createBookSchema;
