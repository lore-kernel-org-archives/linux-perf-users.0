Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167296;
	b=WlBfF+xvrMlEz68ccK0yLenCdzZ2zJnmcuTUq++j7RemY/9fw/Pu8NLF7e1kf5zFOVNi
	 VeQcNHCFf8EOjINEZNCGUbu3es+mLcRGPRSKZG+CVNwKx5Os2NSDG3bIhLJrdUOmhai0i
	 /VrXKCKV9YhDCrXRB6HtQW+n8B5ClRjf1PbpZa594Dm5RzwBjWILu9qK0zZNran55AiIL
	 uM6+czWjJmLJrGKpgCwvQMaKSnu4vxK/B+L5acrU4VS9zbTyHOL3ZbniEVRGSYTVJc32G
	 L49nDgpar4eAaID/ZCUcrexQh7Dn3mOwuE1Xe5X1MITLe/zGOEH2OgXs/GJlwvQa9oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=K/H1NjAauKcAjBS43PT/T6L8WtAmUCA9JDQhWwMuTMw=;
	b=N8BdmP9+m0aC8Mw/gRtpjQ0DGOMhvpzZGrSBzmTAb5w9Yd5oFSQfA3H8oKAPLfjEIWo6
	 IcWmfnoStLegGGs0ahYbz8wkLPxMfCLHX2LEuBFTXAI0kbz0bCesJgtt+EOSdhVpZiq/w
	 vBc9iw3QGnE6g+jIoBACgCdvKbrCQXiuFdHll3xtTTgUSk9GIpOTdUv2JwhNdy4oSM79I
	 bVdE6O40BdxSa2vYOLcfcSbhEhAYcUZg5cjyizRtb5JqdnwiDxoOiXxUq3MkiRXAsBEKu
	 sLKodXVyCALUfhP3sxplc667NPw0hO3tsKI7Bv35RZQRJBxYrl2aLv0y017rVB7t25w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MGJaXbB4;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A91E606A6BC
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 23:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A91E606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MGJaXbB4
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b59be340dbso3741655c88.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 15:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796167295; x=1796772095; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/H1NjAauKcAjBS43PT/T6L8WtAmUCA9JDQhWwMuTMw=;
        b=MGJaXbB435PrSTB88nRm+njxsBkLpjN53hKnDmSH0aZzvKERT5rpP8cAP8VtfGOagN
         NCK9w4MD7x5Yzpq2pVmfoUnlm2608lmoFKKcP76Lhjxv1WZJnQgyRa0nKLy0nMv7aJK9
         7Cnvlugx8oonQkUreStFcgcGTZ88eiHhXoZUYxVsttDq3+hnqt/MB1sxjZxaUk4iFARZ
         45ab5rONX0YcJPiZQPq8mzVrWDQTHddlLq+L8V4M9ehnaj7ukhdE+KsmTFPdWCH8KKlH
         VnLC7fDBOJNx8KBU4p8D/LVQScJMcQxUMCRvTnB/P876IFTXIpdY2MxUwsyiwOFk6PRy
         Jtvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167295; x=1796772095;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/H1NjAauKcAjBS43PT/T6L8WtAmUCA9JDQhWwMuTMw=;
        b=qqsDQrETEhzlSXeF57LmGgMhANvGym30jeat6fwfUDNrtl/i5cQ+JcUqL65iJO6Wc2
         wG/S8IQCl3pDHSSZNIcNqM+ofXD68DtMm47gd+nwFgDnXH1KcSzAcqedhoS12PaqKBCa
         9qANF1KweXbp3f1uZu4KUpTAjRpraDprg18uhRlw0Ojmjod5U7u6+PS4nkGTeJlx7oD7
         JTsdv0eCmEfy37+kuQtiEleBZArjAHeGxaPh+bqz+Nwpyuqwfjrd/krE0Zp5kiPDbPth
         8R9ibQSB+sOsVDBBhnKhIMemP9cJ5onMoH93jR50mSKAOFFjUQk+52BvgGn20Te5KOfD
         6WkA==
X-Forwarded-Encrypted: i=1; AL+hErHk6v3sFlg5HPZ3OhfSbBeegUTzYMgBt6PWjD/DLFpvRODWw2P2zKyuhljD7GhP7hw9Y5CQb0oNeDEpohjW1e59@vger.kernel.org
X-Gm-Message-State: APuU4Z877MaRt9OFDyriQ9gwFQBj/kle1z0KpTHlw5m3OWlTqANALa7p
	cTdAC1b6bagicq/jqO/se5PcVc5HHvReLvha98W1H3aKDYaAToJEusU2QKc1jZDEeVvpRc4W2yz
	tMS8a0a8gqA==
X-Received: from dloo13-n1.prod.google.com ([2002:a05:7023:a4d:10b0:1b5:35b8:3a82])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:8457:20b0:1b2:42e3:e5f0
 with SMTP id a92af1059eb24-1b55689edb4mr34680140c88.12.1796167294757; Tue, 01
 Dec 2026 15:21:34 -0800 (PST)
Date: Tue,  1 Dec 2026 15:21:03 -0800
In-Reply-To: <20261201232116.1988791-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201232116.1988791-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261201232116.1988791-4-irogers@google.com>
Subject: [RFC PATCH 03/16] KVM: Add NMI-safe guest-to-host IP translation infrastructure
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Marc Zyngier <maz@kernel.org>, Alexei Starovoitov <ast@kernel.org>, linux-perf-users@vger.kernel.org, 
	kvm@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Wire up kvm_guest_get_host_ip() in common KVM code and provide the
NMI-safe primitives architectures need to implement
kvm_arch_vcpu_get_ip_gpa() for PERF_SAMPLE_HOST_IP.

Because perf PMIs run in NMI or hardirq-disabled context and cannot
sleep or mix SRCU flavors on kvm->srcu:

- Pair synchronize_srcu_expedited(&kvm->srcu) with
  synchronize_rcu_expedited() in kvm_swap_active_memslots() and add an
  RCU-protected, read-only memslot lookup helper
  (kvm_vcpu_gfn_to_hva_nofault()) so NMI callers never touch kvm->srcu
  or last_used_slot caches.
- Add kvm_vcpu_read_guest_nofault() using copy_from_user_nofault() so
  arch guest page-table reads are non-faulting, NMI-safe, and support
  KVM_MEM_READONLY memslots.
- Add a __weak kvm_arch_vcpu_get_ip_gpa() default returning INVALID_GPA
  and wire kvm_guest_get_host_ip() into kvm_guest_cbs.get_host_ip.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 include/linux/kvm_host.h |  3 ++
 virt/kvm/kvm_main.c      | 64 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index fe300a22ab0f..c3e5366d01ea 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1468,6 +1468,8 @@ DEFINE_VCPU_MAP_CLASS(_readonly);
 
 unsigned long kvm_vcpu_gfn_to_hva(struct kvm_vcpu *vcpu, gfn_t gfn);
 unsigned long kvm_vcpu_gfn_to_hva_prot(struct kvm_vcpu *vcpu, gfn_t gfn, bool *writable);
+int kvm_vcpu_read_guest_nofault(struct kvm_vcpu *vcpu, gpa_t gpa, void *data,
+				unsigned long len);
 int kvm_vcpu_read_guest_page(struct kvm_vcpu *vcpu, gfn_t gfn, void *data, int offset,
 			     int len);
 int kvm_vcpu_read_guest_atomic(struct kvm_vcpu *vcpu, gpa_t gpa, void *data,
@@ -1821,6 +1823,7 @@ static inline bool kvm_arch_intc_initialized(struct kvm *kvm)
 
 #ifdef CONFIG_GUEST_PERF_EVENTS
 unsigned long kvm_arch_vcpu_get_ip(struct kvm_vcpu *vcpu);
+gpa_t kvm_arch_vcpu_get_ip_gpa(struct kvm_vcpu *vcpu);
 
 void __kvm_register_perf_callbacks(unsigned int (*pt_intr_handler)(void),
 				   void (*mediated_pmi_handler)(void));
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 83e727bf6452..7935d4a346a3 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1658,6 +1658,7 @@ static void kvm_swap_active_memslots(struct kvm *kvm, int as_id)
 	mutex_unlock(&kvm->slots_arch_lock);
 
 	synchronize_srcu_expedited(&kvm->srcu);
+	synchronize_rcu_expedited();
 
 	/*
 	 * Increment the new memslot generation a second time, dropping the
@@ -2880,6 +2881,41 @@ unsigned long kvm_vcpu_gfn_to_hva_prot(struct kvm_vcpu *vcpu, gfn_t gfn, bool *w
 	return gfn_to_hva_memslot_prot(slot, gfn, writable);
 }
 
+static unsigned long kvm_vcpu_gfn_to_hva_nofault(struct kvm_vcpu *vcpu,
+						 gfn_t gfn)
+{
+	int as_id = kvm_arch_vcpu_memslots_id(vcpu);
+	struct kvm_memslots *slots;
+	struct kvm_memory_slot *slot;
+
+	guard(rcu)();
+	as_id = array_index_nospec(as_id, KVM_MAX_NR_ADDRESS_SPACES);
+	slots = rcu_dereference(vcpu->kvm->memslots[as_id]);
+	slot = search_memslots(slots, gfn, false);
+	return __gfn_to_hva_many(slot, gfn, NULL, false);
+}
+
+int kvm_vcpu_read_guest_nofault(struct kvm_vcpu *vcpu, gpa_t gpa, void *data,
+				unsigned long len)
+{
+	gfn_t gfn = gpa >> PAGE_SHIFT;
+	int offset = offset_in_page(gpa);
+	unsigned long addr;
+
+	if (WARN_ON_ONCE(offset + len > PAGE_SIZE))
+		return -EINVAL;
+
+	addr = kvm_vcpu_gfn_to_hva_nofault(vcpu, gfn);
+	if (kvm_is_error_hva(addr))
+		return -EFAULT;
+
+	if (copy_from_user_nofault(data, (const void __user *)(addr + offset), len))
+		return -EFAULT;
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_vcpu_read_guest_nofault);
+
 static bool kvm_is_ad_tracked_page(struct page *page)
 {
 	/*
@@ -6578,9 +6614,37 @@ static unsigned long kvm_guest_get_ip(void)
 	return kvm_arch_vcpu_get_ip(vcpu);
 }
 
+gpa_t __weak kvm_arch_vcpu_get_ip_gpa(struct kvm_vcpu *vcpu)
+{
+	return INVALID_GPA;
+}
+
+static unsigned long kvm_guest_get_host_ip(void)
+{
+	struct kvm_vcpu *vcpu = kvm_get_running_vcpu();
+	unsigned long hva = 0;
+	gpa_t gpa;
+
+	/* Retrieving the IP must be guarded by a call to kvm_guest_state(). */
+	if (WARN_ON_ONCE(!kvm_arch_pmi_in_guest(vcpu)))
+		return 0;
+
+	gpa = kvm_arch_vcpu_get_ip_gpa(vcpu);
+	if (gpa != INVALID_GPA) {
+		hva = kvm_vcpu_gfn_to_hva_nofault(vcpu, gpa_to_gfn(gpa));
+		if (kvm_is_error_hva(hva))
+			hva = 0;
+		else
+			hva += offset_in_page(gpa);
+	}
+
+	return hva;
+}
+
 static struct perf_guest_info_callbacks kvm_guest_cbs = {
 	.state			= kvm_guest_state,
 	.get_ip			= kvm_guest_get_ip,
+	.get_host_ip		= kvm_guest_get_host_ip,
 	.handle_intel_pt_intr	= NULL,
 	.handle_mediated_pmi	= NULL,
 };
-- 
2.56.1.915.g69d5ec7298-goog

