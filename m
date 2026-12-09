Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834328;
	b=IQxwthlzRpDrRsDHKLYNhYVZhP2VZWbb8dmFq9GY+ENiCCJmltDK+WGxYfhWIoPY9Ebn
	 N9OjA9S/ruVqFyVWLHkWCa7N1UI23tEuFsoNUvjFka02+uuE5IrCZLJf1QFPpllQORq1n
	 cheeBTwwdHMwn4DXhwn20vepd5P7hJxFY21U4uCvSgycERA62n+jeFMmh9+svqgtUA2NM
	 nt3xf6wBjMG0zATkwCSDWgAMYFt72NdZwyDFnrzxzg1JBTlcvQokUF0sSYGQGTL/3tsgd
	 JQKGP6f4dJe+JGPB3fUlhU4McTGB5oSRuyHL5DXHeJ+3esKZ1aEVHsrl3o/iU0LccOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
	b=rhnkNylYMfKa70Z/PzmVgpfjiSGvL7r1HJNM+jrpxt+ytccxHTkIGCtzaW2Ou1rtAKWS
	 MAzY3cCe3Gt4gdjydx/pNVlnBHMBXEKPITXpR4vgX1CSn5c/+Sy2SRNpd90RTD9wPVI4/
	 2AQ2PtlqME51QWbUltOVZeSw4MU7lYrtAlCENxe0Tl/d0aZehop4KiBo+o3CgCQNqG5h1
	 Ts5OX3avdi2u/3dSEQ/p8KiGU6J4P3TrfOjAFfGwGprQ9mP44el2xlZtfqYT5rU3YM1cJ
	 C8RNRYLvgEZThsi/olMQvcoNueMS53YdSALd6IKuzBdlVpav1V8qJ4N+Gr1reIejshg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ow9AzVpH;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92D8606FA47
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 16:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E92D8606FA47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ow9AzVpH
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso705809a12.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 08:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834327; x=1797439127; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
        b=ow9AzVpHxF2MsY8PuBHQeFRMQMS+h6dwHBNFeF+lI5ElMqgewSdl364NYUM5SVnGhb
         xVpCUzEU97RoBdcOBIOvZ+NU9sQdq2PjQCdHIV+MckcLdCxkgyTsRzugw5JU6R/GSzP3
         CVsUnFlLE5aKUkoTBPxSkqSwrt0uRjZNanUllynQTioqX8X93lP6Htj0HNGANqezoe42
         Xg/ZVUMgZQWJAA1LwMl1QxWboQfhMSiK6gF8EpuLu5DdKZrLAdbo3j7poPDqpWUrNWyw
         gB4mh6nheoeo4v/OVbuEqZU3VBHCsqBzHXKmStlg32v23QmlRMhThx9UeKkpsMqEpg3i
         rfhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834327; x=1797439127;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
        b=zRQWZ+PizBwSoCc0sv5AszqSwa19kRyy5ENYx5wa2B54uNTkSDbCPQLUHfvL9s22AG
         TG8B868iqtnBtnj1kBQxgQ3m6QTV6lwxctTmncOgi3/B7yhrXx2hqBN0pzMUGJxt86Yu
         CABSMLrjm4xo5sa4Vo5Ea0Ju4azI3+A/08GBBVlybMXyv7YBrzlb1OljPOe48E7cOl8e
         dEjlaRf6f9iUrNnzSotTIC4+y9mUBuglTvy0xXWGu1Rl+esy7JQmcSGFUPmBnk0FIAVq
         rpJ6/cdMh6/qZQVjtaR3UaXvTpAwL2lehN/hnODxNpCzv/dW9b66cx7IKE2m0Fb7zs0t
         PAHw==
X-Forwarded-Encrypted: i=1; AL+hErFjLU+nvyNjcRrMYSszhAywt+CSEYXe3iRLkvvkBp4M4pN0aNu6PKkLeq+gLDk++ZiqZznfDYroa/PUbCrh4U+R@vger.kernel.org
X-Gm-Message-State: APuU4Z990jknZm77f2c7BNF9mCORucOHSyNPGFMmHUobdAH1gz6j91FX
	Zja0N8RMHmh7wIgUILwW/u7D06lyWJNXqsFjEmEstFDL37pr7MIwd6jAom2T+xCn+tYgBSU70ys
	Ij6tfZiAHN7QWqWl8BCmmMg==
X-Received: from pghv12.prod.google.com ([2002:a63:f20c:0:b0:ce1:5aba:2380])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:1527:b0:41d:7e9f:6d7e with SMTP id adf61e73a8af0-41d7e9f6eafmr461166637.88.1796834327126;
 Wed, 09 Dec 2026 08:38:47 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:28 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-9-jthoughton@google.com>
Subject: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses without
 an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

Several generic user access paths don't go through the copy helpers
that the previous patch made check for a NULL current->mm. Add the
uaccess_without_mm() check to them as well, so that they warn and fail
without attempting the access:

 - strnlen_user().
 - check_zeroed_user().
 - The iov_iter user copy routines that call into architecture-specific
   helpers: copy_to_user_iter_mc() (copy_mc_to_user()),
   copy_from_user_iter_nocache() (copy_from_user_inatomic_nontemporal()),
   copy_from_user_iter_flushcache() (copy_from_user_flushcache()) and
   zero_to_user_iter() (clear_user()).

Like the previous patch, these are all paths that do a whole copy or
string operation, where the check's cost is negligible.

Only check for a NULL mm here rather than using uaccess_should_fail(),
so as not to start injecting failures in these paths.

Paths implemented entirely by architectures, e.g. get_user(),
put_user() and clear_user(), and direct users of user_access_begin() or
masked user access, are still not covered.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 lib/iov_iter.c     | 8 ++++++++
 lib/strnlen_user.c | 3 +++
 lib/usercopy.c     | 3 +++
 3 files changed, 14 insertions(+)

diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index 61055cce3f42..1738abf9a613 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -204,6 +204,8 @@ static __always_inline
 size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
 			    size_t len, void *from, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	if (access_ok(iter_to, len)) {
 		from += progress;
 		instrument_copy_to_user(iter_to, from, len);
@@ -277,6 +279,8 @@ static __always_inline
 size_t copy_from_user_iter_nocache(void __user *iter_from, size_t progress,
 				   size_t len, void *to, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return copy_from_user_inatomic_nontemporal(to + progress, iter_from, len);
 }
 
@@ -296,6 +300,8 @@ static __always_inline
 size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t progress,
 				      size_t len, void *to, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return copy_from_user_flushcache(to + progress, iter_from, len);
 }
 
@@ -451,6 +457,8 @@ static __always_inline
 size_t zero_to_user_iter(void __user *iter_to, size_t progress,
 			 size_t len, void *priv, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return clear_user(iter_to, len);
 }
 
diff --git a/lib/strnlen_user.c b/lib/strnlen_user.c
index 4a6574b67f82..45709798eb8f 100644
--- a/lib/strnlen_user.c
+++ b/lib/strnlen_user.c
@@ -96,6 +96,9 @@ long strnlen_user(const char __user *str, long count)
 	if (unlikely(count <= 0))
 		return 0;
 
+	if (uaccess_without_mm())
+		return 0;
+
 	if (can_do_masked_user_access()) {
 		long retval;
 
diff --git a/lib/usercopy.c b/lib/usercopy.c
index e2f0bf104a59..9146c729c47a 100644
--- a/lib/usercopy.c
+++ b/lib/usercopy.c
@@ -48,6 +48,9 @@ int check_zeroed_user(const void __user *from, size_t size)
 	if (unlikely(size == 0))
 		return 1;
 
+	if (uaccess_without_mm())
+		return -EFAULT;
+
 	from -= align;
 	size += align;
 
-- 
2.56.1.987.g2ec0ab4260-goog

