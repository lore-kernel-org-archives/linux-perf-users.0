Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234610;
	b=AF510rxSlm1mtfL9vGVQnr8HtSsyAaNQgFTG022GiFx3cxWsMBHx7FIO65585RD1tgEu
	 NgvC6sygzUW5X0VgyAmHbVG4d3UwT1iQnuFvIvR2f+QqmzyhlNs3SIBbG24HEi+hHoS+J
	 dzwwrSaYAuB+BlcLgwcW5TXqx9XIq2IIOCumfLKQQzrRWCrLr48+fjw1EWjpACDeecsT4
	 O3jJaVZjn1gfqgEHBKs83Pr/acl2WvH4MQ4I8QZmoZsgOmZY6LEF4IDVTuYpVE1/J3/kV
	 +vaKT6dW/MQTFSv32lkvkOlq3odBVv3rZS9VC+7JZTqB0FmUgdlFt3qmYMSd5KasJMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+LEGtrLVSxu5BoU/8T0Dy26Vamh0SQx7KYlaEhl8o0E=;
	b=bWmmpLvAJnCqe1lSJGHe3wXObc3Nlzkyb1rPEsxrbAg+T5kSU0YkFNoNpIHfs/SqmgbF
	 9lgvW4Dy/IBxgYAnHnS1MW98KdeqY3I0aFcVQZe2KUv7Uh4puzLHmHZ8hKPIG6+2hfuuN
	 IrhD2VR0yXUfoLnYa4p+bSeGb4bp88LRB7GiA6bsOV5LrJEs9tBn5xLgE4jF6J5zc6UZk
	 AkCdnVmzTSTxa8EDZZ8oO18zASRucGrWcz/dHdWNc3VfwWH/CwK49o/EFZn2EWW7UUKJ4
	 3wPRN/HV3h49sjY4MA51Vh9QVTJyLBWQ2R6rJ3dOC9r1epRm9RAnsqipz4xn6bYolZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1QoJojd;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4C2606A329
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B4C2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1QoJojd
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1849858a91.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 23:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234610; x=1797839410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+LEGtrLVSxu5BoU/8T0Dy26Vamh0SQx7KYlaEhl8o0E=;
        b=y1QoJojd/SBaHZtKiXtLl/YxyjeSfDGpGC5wDfuwFfUsbEAlis4plXd8ONDTA1wTLF
         am8ZfCBfji918jXbX8qmNrVJ8yWeFyaxe0ld50yM8axsYGGykd/ZSzhPhVM/0U+ip2HG
         nTbXF1JqsADfBp5I5Kft4ysrW5qQIVrAFR+cKpMwCa6bIMpM5jOo8+q6jcnmT19PQwZJ
         Yykx5EGvzcOTeujt5lPAqPj0/GOT6CvfzHMji0YrKVMD8WLdUg5SsLxjSfG6ST0fYMMV
         usFDEOevggjJqW6zv7i/sg7d06MPKYFPI73waqjIwa1KLQxaq947QXjR6ZW6hnFJMAQO
         STyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234610; x=1797839410;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+LEGtrLVSxu5BoU/8T0Dy26Vamh0SQx7KYlaEhl8o0E=;
        b=lvw1NsmzAHe4EQ1MlRIdAlgXI+ex+E/7pnxABoqTQGLP3kEJ4R73mpxWYkKyDrRHmp
         jHtd9kwcSDeVVICmvJJr/jAuDYXvvottvrW9YGYxccQYfoTmb4/CZbXA1zBPWzVIZ08T
         yMJgiKwi0Qp6S2Bz9q5BVZn54n6QbQOR6A4KsJ/9oXzGGqFH6bz+DySbTVLOI0ph6aIC
         Ni5ZUT1CCSsg7zrWRgJtgM2J8inzjuIqbpSFi3Beg2UVjDY3uX8lMKrTAdSVRY3g6zHu
         yZGWkbBGdvsXShLB2a60Qi3tB9i/A8z7HghRg16XcnT7onnaB01nMA6H9SVXH0QhGof3
         V8dQ==
X-Gm-Message-State: AB4q+uGLCfSvsKzTsPsaTJ3+UvN8P95IEnLMFbYNdeL1k6cGFdSrzgVT
	qJllkuX8dy7AgNhlIxR7PZZDrp1DBArF8s+S48rmhqL9Sz55nKpY/i3dhppb6A==
X-Gm-Gg: AZFdTZfc9zdQN3Dhyi6L7o6u6KRZzx8Vi3pJo3LrEpFZPHWqACbZVu6J2fN4zy6vITB
	61EVqwcgOTfpu83ZJINDqXEr3vA8kS57bw34d8RRaSZzf3HY+0J67wf0ZG/P11dyhUu6LeNHwul
	H86Z2MzNtUyWHF1XNBpg353OlVNWBwEx/U35pBGYVcP/fhZ1nuJnGWGRecWHi22cBiLWctGq2Ax
	XUNOyXrx0sAzoWfhPqVajfnhq58TxQPSG0GrIFD37y/G4N+uOmvAYisdM0ndiM77wO9BGoJH0Cz
	YR6Z8CHXupZTnIQbv5ExfRpRB4IDjOUALOoVYB3B8j1zuuK66Odi8NRuMsT4OO0wdNKXzTozHa0
	mWU8Tbn/qTSX9SCZzBKzOhWDmfWNnk4Mr4JMKqTKlmqCexqOK5Tf3LDOEbXfBrXGNr906/0NiYL
	RQp5jyo45Y+Yp9X2dxkq4jkE+ieKeIRZqOMpvFzbBue9a1O6K2lzhkNBcmsPtRJ7UFZQ7De36ka
	1MJSS60fiDVC0g/XINSb83w2LkhYr5LQ7k05pzygLK1VetONMvGRTBA0zzTtDBbL0NbK37SJmAp
	SAhlDCP0K50YAYKBynhjbHESTlpD8PRqcRm/piROuA==
X-Received: by 2002:a17:90b:39c7:b0:3b5:7d1d:8842 with SMTP id 98e67ed59e1d1-3b8ea01bb01mr4331153a91.40.1797234609802;
        Sun, 13 Dec 2026 23:50:09 -0800 (PST)
Received: from dong-hd.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b72bsm35450305ad.19.2026.12.13.23.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:09 -0800 (PST)
From: "dong.hd" <sakamotopika@gmail.com>
X-Google-Original-From: "dong.hd" <dong.hd@alibaba-inc.com>
To: linux-perf-users@vger.kernel.org
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com,
	"dong . hd" <sakamotopika@gmail.com>
Subject: [PATCH 0/2] perf: Unmap rotated output files after build-ID scanning
Date: Mon, 14 Dec 2026 15:47:32 +0800
Message-ID: <20261214074734.3343156-1-dong.hd@alibaba-inc.com>
X-Mailer: git-send-email 2.43.0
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

From: dong.hd <sakamotopika@gmail.com>

When perf record scans rotated output for build IDs, it can leave each
old file mapped. The first patch fixes reader teardown; the second adds
regression tests for single-file and directory input.

In a Linux 6.6.74 QEMU guest, all four C subtests failed with the fix
reverted and passed with it applied, including with a symlinked /tmp.
In a separate manual run with build-ID scanning enabled, five switches
left five old mappings before the fix and none after it. AUX trace was
not tested separately.

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
