Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400837;
	b=QP5mBMOnPl80Kd678tLXQeiLHHNP78Kwm/eMJhuMBkNZSXCnOTueeSCUUbezganKQ0wa
	 xYptNo0Q+Bf9ya0YHFbUWm/DjoliKtS27VpBCw+BkPgO96bK7MejMptUwsTcTgvBtYx22
	 XIu1W8wwAvJKXZ2Ag0wch79cs82xgo5OjKYkMQiIz8mJydICxWUciWiS54D3GTY8i8nu3
	 5OP0vjwv6J6EljRBE++9qgJtx+q/EbTM4pavaEl9TXLsDbeWH+jlUrp8NutRvpR2DTRI8
	 FkGPKYaveOBJgTI30MdjNr1MyGvxjfpJmORnbCH+4jMIvkGcjnuOWBSwcIXgRXBifBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=alrgpApOkOmjxogL+/PMFRMOf0UDJnvlmK436i1nS0Y=;
	b=YaCP1jfnecFJcObSj2BNi4Ak+AMLskehwF+L3cBzNGqGc0O9AFicHCdhyDF0O408iSTq
	 +NJfURDKSMQ16DXzj7/QSZg6K36paBFLQq+gbR2QEI8LVDvEk+guybBrPhawENKxZjeXE
	 QRbB6Cpmvkmq/7uDfEksZ+9Kox+1a8Te2m4CFHAkIDIM8yanRaAxE6GPw0VeioGw/+MDk
	 AkFeKtnsrHQWUnmB90TkMUEWj+cybniK9kgFNiwJWO+eQdcFhVTgo2k2BPmSXFBU4cubi
	 3INcAdHxYOYtyV9niRMd29Py81RXWSzKLVM12s0CPZRWHtvVVE08O2hsaQgmyrUVPnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kb57Gygm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B487E606A6BF;
	Wed, 16 Dec 2026 06:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kb57Gygm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D0691F01576;
	Wed, 16 Dec 2026 06:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400837;
	bh=alrgpApOkOmjxogL+/PMFRMOf0UDJnvlmK436i1nS0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kb57GygmJ7k1y9JpfKsf+aLLqFEynwjem2vigO684Np28/rccXoyukiujJZq1oxCO
	 2TE0xHk5qn2wO/whqa8TC5j8wH8G0k13mhavoLoyuHqeD83hI4nLqx8jgCcSEDdRwz
	 CDdqU0/UpeSis6I2MsR/aCqK5F86OhOLutoRbJmSSDYn5EOrOoa1bXVSEIE8Xasm/l
	 l+kwZneFe5oK7A22I3Z86zcCJjGXKpZH6HTwUsN1TOpIqxrV6Jkkk94Q9smRFnxYSO
	 F4zUmrgPuzU9n3VxWOzkeBOFbY1PpdR65KypM+XAqseQUQEaQb74tIn99dILUe9M6z
	 jaEleB4ngc58w==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v5 09/29] perf dso: Add dso__data_is_open() helper
Date: Tue, 15 Dec 2026 22:00:10 -0800
Message-ID: <20261216060030.1035826-10-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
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

Add dso__data_is_open() helper taking enum dso_binary_type and use it
in tests/dso-data.c instead of checking dso__data(dso)->fd directly.
This prepares for supporting per-binary-type data caches and file
descriptors.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/dso-data.c | 12 ++++++++----
 tools/perf/util/dso.c       | 11 +++++++++++
 tools/perf/util/dso.h       |  2 ++
 3 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
index 6ef59929e6c03df2..edcecc73235e615c 100644
--- a/tools/perf/tests/dso-data.c
+++ b/tools/perf/tests/dso-data.c
@@ -297,14 +297,16 @@ static int test__dso_data_cache(struct test_suite *test __maybe_unused, int subt
 	}
 
 	/* verify the first one is already open */
-	TEST_ASSERT_VAL("dsos[0] is not open", dso__data(machine.dsos.dsos[0])->fd != -1);
+	TEST_ASSERT_VAL("dsos[0] is not open",
+			dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* open +1 dso to reach the allowed limit */
 	fd = dso__data_fd(machine.dsos.dsos[i], &machine);
 	TEST_ASSERT_VAL("failed to get fd", fd > 0);
 
 	/* should force the first one to be closed */
-	TEST_ASSERT_VAL("failed to close dsos[0]", dso__data(machine.dsos.dsos[0])->fd == -1);
+	TEST_ASSERT_VAL("failed to close dsos[0]",
+			!dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* cleanup everything */
 	dsos__delete(&machine.dsos);
@@ -381,7 +383,8 @@ static int test__dso_data_reopen(struct test_suite *test __maybe_unused, int sub
 	 * dso_0 should get closed, because we reached
 	 * the file descriptor limit
 	 */
-	TEST_ASSERT_VAL("failed to close dso_0", dso__data(dso_0)->fd == -1);
+	TEST_ASSERT_VAL("failed to close dso_0",
+			!dso__data_is_open(dso_0, DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* open dso_0 */
 	fd = dso__data_fd(dso_0, &machine);
@@ -391,7 +394,8 @@ static int test__dso_data_reopen(struct test_suite *test __maybe_unused, int sub
 	 * dso_1 should get closed, because we reached
 	 * the file descriptor limit
 	 */
-	TEST_ASSERT_VAL("failed to close dso_1", dso__data(dso_1)->fd == -1);
+	TEST_ASSERT_VAL("failed to close dso_1",
+			!dso__data_is_open(dso_1, DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
 
 	/* cleanup everything */
 	close(fd_extra);
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 2273627775193ed0..c9603e886b494932 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1011,6 +1011,17 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine)
 		dso_data->status = DSO_DATA_STATUS_ERROR;
 }
 
+bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __maybe_unused)
+{
+	bool open;
+
+	mutex_lock(&dso__data_open_lock);
+	open = dso__data(dso)->fd >= 0;
+	mutex_unlock(&dso__data_open_lock);
+
+	return open;
+}
+
 /**
  * dso__data_get_fd - Get dso's data file descriptor
  * @dso: dso object
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index d6feeedb2df59d11..a46e7ae4cc204df4 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -939,6 +939,8 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
  *
  * TODO
 */
+bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
+	__must_not_hold(&dso__data_open_lock);
 bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 	__cond_acquires(true, &dso__data_open_lock);
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

