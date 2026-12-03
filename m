Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306027;
	b=HyF9N+85pYQzmwcrDUP/5liO1yvWRCXD0hQkHbsM+klcEfJna5I9H2dFIuymd75B5SrY
	 Dd/ncoknGp+RAuUdyLqeDmYIwPYgjVJq4bSoUFsZgo9vTwi1RzQDFC/ONyi7tn8UWynHO
	 ZF2SjRu9caytAsvBbsbGwpZV2q9di+o5eFcfP3Ojk0aTwLKvlLGy3GxLNherWYP++KHwn
	 7YTIVvYOjIkP1+JTLf9FaXnvVVBUpKs/jzLwzz13KyBA6KqwhYGtNLEF8xbHKq81abaST
	 4yRRiw/8H3pfvkPomBu64fHRwN4jnbtXm049vfhFT0uTeifVQpTSeCOqMg97DcJ9uPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306027;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=R3rx3oqfQfOkfTGqhL3TEnY75Dpou+sLQo77xmfdS7c=;
	b=kHbiPXvaEA55EdVQGFmL6xKKPHrjDROY/gA60BzIdYlQfFV/m4rdIlRubmoELGI0tOEJ
	 oz1PoyXV3PcGcj7ohF1hNrNNOznRqbguZ/ElC+iAzhTSJ1QLnXRhsz+/chyGQmMpd1PQF
	 /jTIuElnkr4xV/XOUVXrLSkoZn3L6pJ87Y8eB0N8fkMR6iIbpv0dWEycBxWn64XZoYFdJ
	 X7uf8qmNdeptPR15ZZmidt0nyVXbOHaXUHfUBCYNAzCSujL+KDXaoEpE+cfuL82jf02ey
	 89sNvPSYlZ1LssSupTTHNDjjMrnqZ1Ln3NsQceRrEWsem+c1fAsJeI+UWtHnWksWsjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fqQRhifl;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64691606A322
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 13:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64691606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fqQRhifl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796306025;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R3rx3oqfQfOkfTGqhL3TEnY75Dpou+sLQo77xmfdS7c=;
	b=fqQRhifl8mzPTPgWisqD2uYyrmcwkLTklgNMKlBgZGGTNnjAvEbOkTI9Oi6RMMtP7qjZtm
	Y+Tl19gQ94e1lqvz9mq7N0EpUYmqy8J9pQvRYLenrLcXOzWl7hB5Uy3iTJ/e0NENcxlcjY
	m/0g4CiOL4iJVYoqX85tjUx129gVTD4=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-371-A-6DfSrJMI2D4nQMMaCYkQ-1; Thu,
 3 Dec 2026 13:53:41 +0000
X-MC-Unique: A-6DfSrJMI2D4nQMMaCYkQ-1
X-Mimecast-MFC-AGG-ID: A-6DfSrJMI2D4nQMMaCYkQ_1796306017
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AA2FC18A5DB2;
	Thu,  3 Dec 2026 13:53:35 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 5AA891956054;
	Thu,  3 Dec 2026 13:53:27 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 14:53:35 +0100 (CET)
Date: Thu, 3 Dec 2026 14:53:26 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Nicolas Pitre <nico@fluxnic.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Jan Kara <jack@suse.cz>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org, linux-mm@kvack.org,
	selinux@vger.kernel.org
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
Message-ID: <axF0VqUwSjUTIZWY@redhat.com>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On 12/03, David Hildenbrand (Arm) wrote:
>
> Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer check
> the VMA flags, assuming that a trap instruction in a VMA implies that we
> installed a breakpoint there. But we never install breakpoints into
> some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> trap instruction at the offset of a uprobe, executing it in such a VMA
> will find the uprobe, and instead of delivering SIGTRAP, > we let the task
> loop on that trap instruction forever.

OK, I guess this can really happen if prepare_uprobe() wasn't called...

LGTM,

Acked-by: Oleg Nesterov <oleg@redhat.com>

