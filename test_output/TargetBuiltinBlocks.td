let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

let Attributes = [CustomTypeChecking], Features = "mte" in {
	def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;
	def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;
	def ldg : AArch64TargetBuiltin<"void * (void *)">;
}

let Attributes = [NoThrow, Const], Features = "v8.3a" in {
	def jcvt : AArch64TargetBuiltin<"int32_t (double)">;
}

let Features = "mte,mops" in {
	def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;
}

let Attributes = [NoThrow, Const] in {
	def rsr : AArch64Builtin<"unsigned int (const char *)">;
	def rsr64 : AArch64Builtin<"uint64_t (const char *)">;
	def rsrp : AArch64Builtin<"void * (const char *)">;
	def wsr : AArch64Builtin<"void (const char *, unsigned int)">;
	def wsr64 : AArch64Builtin<"void (const char *, uint64_t)">;
	def wsrp : AArch64Builtin<"void (const char *, const void *)">;
}

let Attributes = [NoThrow, Const], Features = "d128" in {
	def rsr128 : AArch64TargetBuiltin<"__uint128_t (const char *)">;
	def wsr128 : AArch64TargetBuiltin<"void (const char *, __uint128_t)">;
}

let Attributes = [NoThrow, Const], Features = "crc" in {
	def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)">;
}

