import {readFileSync} from "node:fs"

type Entry = {
    value: number,
    count: number,
}

const INPUT = "./test_input.txt";
// const INPUT = "./puzzle_input.txt";

function main() {
    const data = readFileSync(INPUT, "utf8").trim()
    const lines = data ? data.split(/\r?\n/) : []

    const solve = (mostCommmon: boolean): number => {
        const entries: Entry[] = [];

        for (const line of lines) {
            const value = Number(line);
            const existing = entries.find((item) => item.value === value);

            if (existing) existing.count += 1
            else entries.push({value, count: 1})
        }

        entries.sort((a, b) => {
            if (mostCommmon) return b.count - a.count;
            return a.count - b.count;
        })

        const topThree = entries.slice(0, 3);
        let product = 1;

        for (const item of topThree) {
            product *= item.value
        }

        return product;
    }

    console.log("Part 1:", solve(true));
    console.log("Part 2:", solve(false));
}
main()
