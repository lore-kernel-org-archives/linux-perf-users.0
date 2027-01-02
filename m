Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894594;
	b=oG0T3K7N8o+vJB8QrMtKoZ94LWWnTrs/MEx+6s/DF92/NDs8vd+vJHo+gRqtN9AvWclg
	 GyJoY+aMqwtx+WiLqp3wJMa7CMU05wRUaPZHEGrIs4NS3yoTPSGk4WW0BAESVsKcZeFeb
	 Qqv8rkYi9y22XkR5nM3A96M/JEn2lyNdmgZLng9vZrWsovompnzcWEpA4FMBOl323Vvrm
	 8fACMn1pwwMsDJwD9NRsjmc+AIoiiPxgYuKl9I01/Iyyn5lQo0/Ox/gzW60APC74FT3Xx
	 z8xDWWHp+1YrH3/6IVT1chYsW2jw9qzznFkUpYdzkEY9haeZYED01wCUSmhFim8ur3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894594;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=KJAkfC8OMqtcR3Cc1O0DjZY7z+6SyxlqqKr2KuH+EHY=;
	b=ZJ1c6zMAB1GtnZqc0WDdN3VsCgOb9sbs30gpzsqDZ+62b+LDF6zANBXK14c9hMYIGvHP
	 d+ZZ4BitjeIlD0SbK44826YCRS8A28L03aOgOn4nzqcfejfb76aCxWGemo8fGQMlqBh8V
	 UDappWFoNSuJVtL3uXr8qKA5uGp/fVY5WSKPqC/vaTatoysyJyVvRMLqoVV2F+uWQXMGs
	 FzRigTAJRkgNS33I5SVuE91UKs6HHY9x6nXiwTpH/Gz6RtVNnhmEcPylTJN5LgEENBwOt
	 zAqNM8LgZMCT7fZyTaNUdWVN8NmnZbDAaZmOGBuvvTaq/MRS53X+yKjGUuJhDjyoOnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=elp1+cRx;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F28606A688;
	Sat,  2 Jan 2027 12:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F28606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=elp1+cRx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=KJ
	AkfC8OMqtcR3Cc1O0DjZY7z+6SyxlqqKr2KuH+EHY=; b=elp1+cRxLDB2IcngIL
	Ut1fcRTy8jK9KfLDlBY5ZYZJmRhPA2aBb/8C6EZ19b+pv9d1zkeL4iv4frFYPw1p
	M1wI+z5o1xIZufS8xukg7Qag717stMJkQEfAQwmbryvONVbem5EoD/IKWuHS/fD5
	6Pyafh9ui69zWVEBS5TjTuiVY=
Received: from rog (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3_5m98zhrdM7ITQ--.44517S2;
	Sat, 02 Jan 2027 20:55:26 +0800 (CST)
From: Wenpeng He <zeknes@163.com>
To: Shuah Khan <shuah@kernel.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Thomas Gleixner <tglx@linutronix.de>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kselftest@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/perf_events: Avoid hardcoded 4KB page size in mmap test
Date: Sat,  2 Jan 2027 20:55:18 +0800
Message-ID: <20270102125518.2188668-1-zeknes@163.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3_5m98zhrdM7ITQ--.44517S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKw43JFW7GryxGw15ZryftFb_yoWfZr17pa
	18Wws0kr4jgwn2qw1UXrn8Xa1DXws5ta1DK3sxW3y8C3Z7XFn7ZFs3KF98CFWrtr92qr15
	JrZ8W3yfA3yDX3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j8BMtUUUUU=
X-CM-SenderInfo: x2hn0vrv6rljoofrz/xtbC7R4VkGs4876dFAAA3h

tools/testing/selftests/perf_events/mmap.c hardcodes RB_SIZE (0x3000),
AUX_SIZE (0x10000), AUX_OFFS (0x4000), and HOLE_SIZE (0x1000) assuming
a 4KB page size.

On 16KB-page kernels, mmap() rounds RB_SIZE (12KB) up to a single 16KB
page, which perf_mmap_rb() accepts as a metadata-only mapping with zero
data pages. HOLE_SIZE (4KB) also rounds up to 16KB, so the mremap(),
munmap(), and MAP_FIXED mmap() calls intended to split or shrink the VMA
operate on the entire single-page mapping and unexpectedly succeed. In
addition, REGION_AUX_OFFS (2 * 0x3000 = 0x6000) is not aligned to 16KB
or 64KB pages, and AUX_OFFS (0x4000) is not aligned to 64KB pages.

Define the buffer, offset, hole, and reservation sizes in pages and
scale them by sysconf(_SC_PAGESIZE) during fixture setup. This preserves
the existing layout on 4KB kernels while maintaining (1 + 2^n) ring
buffer sizing, power-of-two AUX sizing, and page-aligned MAP_FIXED
offsets on larger page sizes such as 16KB and 64KB.

Tested on arm64 (16KB pages), where perf_mmap.rb.{remap,unmap,map}
previously failed and now pass, and on x86_64 (4KB pages) with no
regressions.

Fixes: 084d2ac4030c ("selftests/perf_events: Add a mmap() correctness test")
Signed-off-by: Wenpeng He <zeknes@163.com>
---
 tools/testing/selftests/perf_events/mmap.c | 93 +++++++++++++---------
 1 file changed, 55 insertions(+), 38 deletions(-)

diff --git a/tools/testing/selftests/perf_events/mmap.c b/tools/testing/selftests/perf_events/mmap.c
index d1fa8ec..ab4548f 100644
--- a/tools/testing/selftests/perf_events/mmap.c
+++ b/tools/testing/selftests/perf_events/mmap.c
@@ -16,15 +16,15 @@
 
 #include "kselftest_harness.h"
 
-#define RB_SIZE		0x3000
-#define AUX_SIZE	0x10000
-#define AUX_OFFS	0x4000
+#define RB_PAGES	3
+#define AUX_PAGES	16
+#define AUX_OFFS_PAGES	4
 
-#define HOLE_SIZE	0x1000
+#define HOLE_PAGES	1
 
 /* Reserve space for rb, aux with space for shrink-beyond-vma testing. */
-#define REGION_SIZE	(2 * RB_SIZE + 2 * AUX_SIZE)
-#define REGION_AUX_OFFS (2 * RB_SIZE)
+#define REGION_PAGES		(2 * RB_PAGES + 2 * AUX_PAGES)
+#define REGION_AUX_OFFS_PAGES	(2 * RB_PAGES)
 
 #define MAP_BASE	1
 #define MAP_AUX		2
@@ -36,24 +36,25 @@ FIXTURE(perf_mmap)
 	int		fd;
 	void		*ptr;
 	void		*region;
+	unsigned long	page_size;
 };
 
 FIXTURE_VARIANT(perf_mmap)
 {
 	bool		aux;
-	unsigned long	ptr_size;
+	unsigned long	ptr_pages;
 };
 
 FIXTURE_VARIANT_ADD(perf_mmap, rb)
 {
 	.aux = false,
-	.ptr_size = RB_SIZE,
+	.ptr_pages = RB_PAGES,
 };
 
 FIXTURE_VARIANT_ADD(perf_mmap, aux)
 {
 	.aux = true,
-	.ptr_size = AUX_SIZE,
+	.ptr_pages = AUX_PAGES,
 };
 
 static bool read_event_type(struct dirent *dent, __u32 *type)
@@ -80,20 +81,33 @@ FIXTURE_SETUP(perf_mmap)
 		.exclude_kernel	= 1,
 		.exclude_hv	= 1,
 	};
+	unsigned long region_size, region_aux_offs;
+	unsigned long rb_size, aux_size, aux_offs;
 	struct perf_event_attr attr_ok = {};
 	unsigned int eacces = 0, map = 0;
 	struct perf_event_mmap_page *rb;
 	struct dirent *dent;
 	void *aux, *region;
+	long page_size;
 	DIR *dir;
 
 	self->ptr = NULL;
 
+	page_size = sysconf(_SC_PAGESIZE);
+	ASSERT_GT(page_size, 0);
+
+	self->page_size = page_size;
+	rb_size = RB_PAGES * self->page_size;
+	aux_size = AUX_PAGES * self->page_size;
+	aux_offs = AUX_OFFS_PAGES * self->page_size;
+	region_size = REGION_PAGES * self->page_size;
+	region_aux_offs = REGION_AUX_OFFS_PAGES * self->page_size;
+
 	dir = opendir(EVENT_SRC_DIR);
 	if (!dir)
 		SKIP(return, "perf not available.");
 
-	region = mmap(NULL, REGION_SIZE, PROT_NONE, MAP_ANON | MAP_PRIVATE, -1, 0);
+	region = mmap(NULL, region_size, PROT_NONE, MAP_ANON | MAP_PRIVATE, -1, 0);
 	ASSERT_NE(region, MAP_FAILED);
 	self->region = region;
 
@@ -112,7 +126,7 @@ FIXTURE_SETUP(perf_mmap)
 		}
 
 		// Check whether the event supports mmap()
-		rb = mmap(region, RB_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED | MAP_FIXED, fd, 0);
+		rb = mmap(region, rb_size, PROT_READ | PROT_WRITE, MAP_SHARED | MAP_FIXED, fd, 0);
 		if (rb == MAP_FAILED) {
 			close(fd);
 			continue;
@@ -127,22 +141,22 @@ FIXTURE_SETUP(perf_mmap)
 		if (!variant->aux)
 			continue;
 
-		rb->aux_offset = AUX_OFFS;
-		rb->aux_size = AUX_SIZE;
+		rb->aux_offset = aux_offs;
+		rb->aux_size = aux_size;
 
 		// Check whether it supports a AUX buffer
-		aux = mmap(region + REGION_AUX_OFFS, AUX_SIZE, PROT_READ | PROT_WRITE,
-			   MAP_SHARED | MAP_FIXED, fd, AUX_OFFS);
+		aux = mmap(region + region_aux_offs, aux_size, PROT_READ | PROT_WRITE,
+			   MAP_SHARED | MAP_FIXED, fd, aux_offs);
 		if (aux == MAP_FAILED) {
-			munmap(rb, RB_SIZE);
+			munmap(rb, rb_size);
 			close(fd);
 			continue;
 		}
 
 		attr_ok = attr;
 		map = MAP_AUX;
-		munmap(aux, AUX_SIZE);
-		munmap(rb, RB_SIZE);
+		munmap(aux, aux_size);
+		munmap(rb, rb_size);
 		close(fd);
 		break;
 	}
@@ -158,7 +172,7 @@ FIXTURE_SETUP(perf_mmap)
 	self->fd = syscall(SYS_perf_event_open, &attr_ok, 0, -1, -1, 0);
 	ASSERT_NE(self->fd, -1);
 
-	rb = mmap(region, RB_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED | MAP_FIXED, self->fd, 0);
+	rb = mmap(region, rb_size, PROT_READ | PROT_WRITE, MAP_SHARED | MAP_FIXED, self->fd, 0);
 	ASSERT_NE(rb, MAP_FAILED);
 
 	if (!variant->aux) {
@@ -169,40 +183,41 @@ FIXTURE_SETUP(perf_mmap)
 	if (map != MAP_AUX)
 		SKIP(return, "No AUX event found.");
 
-	rb->aux_offset = AUX_OFFS;
-	rb->aux_size = AUX_SIZE;
-	aux = mmap(region + REGION_AUX_OFFS, AUX_SIZE, PROT_READ | PROT_WRITE,
-		   MAP_SHARED | MAP_FIXED, self->fd, AUX_OFFS);
+	rb->aux_offset = aux_offs;
+	rb->aux_size = aux_size;
+	aux = mmap(region + region_aux_offs, aux_size, PROT_READ | PROT_WRITE,
+		   MAP_SHARED | MAP_FIXED, self->fd, aux_offs);
 	ASSERT_NE(aux, MAP_FAILED);
 	self->ptr = aux;
 }
 
 FIXTURE_TEARDOWN(perf_mmap)
 {
-	ASSERT_EQ(munmap(self->region, REGION_SIZE), 0);
+	ASSERT_EQ(munmap(self->region, REGION_PAGES * self->page_size), 0);
 	if (self->fd != -1)
 		ASSERT_EQ(close(self->fd), 0);
 }
 
 TEST_F(perf_mmap, remap)
 {
+	unsigned long size = variant->ptr_pages * self->page_size;
+	unsigned long hole_size = HOLE_PAGES * self->page_size;
 	void *tmp, *ptr = self->ptr;
-	unsigned long size = variant->ptr_size;
 
 	// Test the invalid remaps
-	ASSERT_EQ(mremap(ptr, size, HOLE_SIZE, MREMAP_MAYMOVE), MAP_FAILED);
-	ASSERT_EQ(mremap(ptr + HOLE_SIZE, size, HOLE_SIZE, MREMAP_MAYMOVE), MAP_FAILED);
-	ASSERT_EQ(mremap(ptr + size - HOLE_SIZE, HOLE_SIZE, size, MREMAP_MAYMOVE), MAP_FAILED);
+	ASSERT_EQ(mremap(ptr, size, hole_size, MREMAP_MAYMOVE), MAP_FAILED);
+	ASSERT_EQ(mremap(ptr + hole_size, size, hole_size, MREMAP_MAYMOVE), MAP_FAILED);
+	ASSERT_EQ(mremap(ptr + size - hole_size, hole_size, size, MREMAP_MAYMOVE), MAP_FAILED);
 	// Shrink the end of the mapping such that we only unmap past end of the VMA,
 	// which should succeed and poke a hole into the PROT_NONE region
-	ASSERT_NE(mremap(ptr + size - HOLE_SIZE, size, HOLE_SIZE, MREMAP_MAYMOVE), MAP_FAILED);
+	ASSERT_NE(mremap(ptr + size - hole_size, size, hole_size, MREMAP_MAYMOVE), MAP_FAILED);
 
 	// Remap the whole buffer to a new address
 	tmp = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED | MAP_ANONYMOUS, -1, 0);
 	ASSERT_NE(tmp, MAP_FAILED);
 
 	// Try splitting offset 1 hole size into VMA, this should fail
-	ASSERT_EQ(mremap(ptr + HOLE_SIZE, size - HOLE_SIZE, size - HOLE_SIZE,
+	ASSERT_EQ(mremap(ptr + hole_size, size - hole_size, size - hole_size,
 			 MREMAP_MAYMOVE | MREMAP_FIXED, tmp), MAP_FAILED);
 	// Remapping the whole thing should succeed fine
 	ptr = mremap(ptr, size, size, MREMAP_MAYMOVE | MREMAP_FIXED, tmp);
@@ -212,24 +227,26 @@ TEST_F(perf_mmap, remap)
 
 TEST_F(perf_mmap, unmap)
 {
-	unsigned long size = variant->ptr_size;
+	unsigned long size = variant->ptr_pages * self->page_size;
+	unsigned long hole_size = HOLE_PAGES * self->page_size;
 
 	// Try to poke holes into the mappings
-	ASSERT_NE(munmap(self->ptr, HOLE_SIZE), 0);
-	ASSERT_NE(munmap(self->ptr + HOLE_SIZE, HOLE_SIZE), 0);
-	ASSERT_NE(munmap(self->ptr + size - HOLE_SIZE, HOLE_SIZE), 0);
+	ASSERT_NE(munmap(self->ptr, hole_size), 0);
+	ASSERT_NE(munmap(self->ptr + hole_size, hole_size), 0);
+	ASSERT_NE(munmap(self->ptr + size - hole_size, hole_size), 0);
 }
 
 TEST_F(perf_mmap, map)
 {
-	unsigned long size = variant->ptr_size;
+	unsigned long size = variant->ptr_pages * self->page_size;
+	unsigned long hole_size = HOLE_PAGES * self->page_size;
 
 	// Try to poke holes into the mappings by mapping anonymous memory over it
-	ASSERT_EQ(mmap(self->ptr, HOLE_SIZE, PROT_READ | PROT_WRITE,
+	ASSERT_EQ(mmap(self->ptr, hole_size, PROT_READ | PROT_WRITE,
 		       MAP_PRIVATE | MAP_ANON | MAP_FIXED, -1, 0), MAP_FAILED);
-	ASSERT_EQ(mmap(self->ptr + HOLE_SIZE, HOLE_SIZE, PROT_READ | PROT_WRITE,
+	ASSERT_EQ(mmap(self->ptr + hole_size, hole_size, PROT_READ | PROT_WRITE,
 		       MAP_PRIVATE | MAP_ANON | MAP_FIXED, -1, 0), MAP_FAILED);
-	ASSERT_EQ(mmap(self->ptr + size - HOLE_SIZE, HOLE_SIZE, PROT_READ | PROT_WRITE,
+	ASSERT_EQ(mmap(self->ptr + size - hole_size, hole_size, PROT_READ | PROT_WRITE,
 		       MAP_PRIVATE | MAP_ANON | MAP_FIXED, -1, 0), MAP_FAILED);
 }
 
-- 
2.98.0

