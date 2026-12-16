Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400836;
	b=QV38pvu+zTW05uX7lI+ceNesFX7RzI5OHlZbBbj2MKQt8rP6Ndz5aUORa7EunG5+QkoP
	 5OKIbFSPqTUf6HJ/xsUp4cleHhw7cFbD0HrIG55sBqyeFn45ZuqmLyfISPwqyYa1+kgS9
	 cXLXqhrG06FAXNyddrZawS0vHijSF+Uo4kqQms6cBmbD3SbTpBiYpg/vkX+jA+DOH3+IM
	 dqWQ0nID14d1h+pJ1Kz0m7aOt2ZE2sEdy1IBLKx4VIwlRaB20kP9IbZcZ6dtYU23uFivW
	 +v+gKOYIysqrELE6t4bZ1QKd/lJnZ6SVt2niQxgtEmgCcAEsAWKyMlUW1rqsArUpkVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6JeVEpYHLUykcgXOtu1tP9ftEwo4mVSbssk0La27EFE=;
	b=X9NjINn5Y1VcXdd/u24n9OHhVSO8yCMgrhtAHTFjyn8/lYUgsB7hDVYHMvKLpV67h03L
	 64apRUDqq//sMWAmyZB3Si8EdgohO+ZrvOXvRSB9exFrGMzLaYXzAe2X69qGypQdlFB8r
	 DFZT12DH+zba1npHCmUNFW/Ug8l0ewrpWtaYRFxmXPjZ0/X5YnMA6lE7XJ0X4ss8Fo5Js
	 mFGjAcVNFCBNbwlv+AcyMRc6B9uODiAlrNFkGmcM6a+qfnz9scz+0r1weZhkKBbTZ72q1
	 8MAliqH8fpt6RkkYQR/RUjS84bN8EKGF6JfyZ3h+wiSO5u5ejJXMU2cr6WoL86AOPMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erBGiHFk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C54606A690;
	Wed, 16 Dec 2026 06:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erBGiHFk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0601F0156A;
	Wed, 16 Dec 2026 06:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400836;
	bh=6JeVEpYHLUykcgXOtu1tP9ftEwo4mVSbssk0La27EFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=erBGiHFk21leTf+vyVjkMesG36Brb1jNEkeDh7t7mBxBhjZNASMArkc/vrrUIi+Nm
	 ssGKBNxO66anJ/VEYyn3nvGJr06eGihYOHXgjHb22tygMD9vZX5xMO5ZQ+1uOYeu29
	 wp9E/X1HxQkplyXvtsHxTVm/D520erEqunrjkLojVGAOYG2HQVCWW1+IXFdokT6uVw
	 630wy0bufd/jZi6JJuqmSCR96p3Kgj1qbXT1wmWjEy/75r8rSHJAOFAOdvC+Kg0y+I
	 kfl6B6mZ2wXxwfdxfSxrdMBAmXOjIT/AXTEXrEsumZVBMt1nzGIaQnfmHXWOvJC2Xu
	 4nO2r7cw6q/LQ==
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
Subject: [PATCH v5 07/29] perf dso: Make dso__data_file_size() static
Date: Tue, 15 Dec 2026 22:00:08 -0800
Message-ID: <20261216060030.1035826-8-namhyung@kernel.org>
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

dso__data_file_size() has no callers outside dso.c, so remove its
declaration from dso.h and make it static.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 2 +-
 tools/perf/util/dso.h | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index f09b86f8d0480426..11049a607830e35d 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1371,7 +1371,7 @@ static int file_size(struct dso *dso, struct machine *machine)
 	return ret;
 }
 
-int dso__data_file_size(struct dso *dso, struct machine *machine)
+static int dso__data_file_size(struct dso *dso, struct machine *machine)
 {
 	if (dso__data(dso)->file_size)
 		return 0;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 99b44b298da58fd2..82bc2955b42288ef 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -944,7 +944,6 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
-int dso__data_file_size(struct dso *dso, struct machine *machine);
 off_t dso__data_size(struct dso *dso, struct machine *machine);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

