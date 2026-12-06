Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600361;
	b=SKzCI6EFH9WcAzMFnCQA4Chr7K63m3BsmtP5rHh7iWuLkX2qNTEo/OQ1TxaycmyA+2yY
	 l65jrNq5T8HtAAMrvECQC4lR6SPQR/cSfpEwOmDSzW9Jf8oHcvdazGiohbI+julqt73b6
	 oIZLFvgJnj2o6T2Qe3S+gZCEmO9rfvZZbP3UTmipBfIY/eQ/2YBw8lCMnPLijououAtbc
	 poDQk594S8ztvztMPgzK/opbxcOmYPKL4MfPm2s3ZK1uNSkxiV2G0QmTCtv4h5qAJ7TjQ
	 CxQx8bU8zLhN2cZ8WSlemvV2tYh/YTMWejzFTtLRArTPxKKL81op303T69KtDZfCkww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vPuF7QQLxJaJMmw5FwyjU+9ciGhQpUFaTkSepGpVRuc=;
	b=TWtnlSpR7OtDKgqxG9AYyMW393K3fv3lNT0rVynpUGJw+1pqPldtYsJfwO09pHUI17sm
	 LqtsnQQyTLfNm9zHvj8Ql5zD4lQPhUVZOh7Q4nV7TG4YLec9wTJ49wbQh7uA7fLljSTkq
	 +njSEKFL89qeH2Ov/KwofNDfBK4hWX9BkueBhkW1tdP9FZTtCQkqDl/hBYWAi+Rn3CETJ
	 sX0mmUlesSxfsXHGq9A/MoxlkXm9Wp+js4uG+ZHdv+EYaoUgINWA7DORN2l8MI5JnxS56
	 zXV6rmE5dlycnJujegNT+GuRZ+zkwk/92LaoCHOLCDWzLS0scCz2UPTMBxTKaM+b9YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw0kTT7T;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E372606A31F
	for <linux-sh@vger.kernel.org>; Sun,  6 Dec 2026 23:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E372606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw0kTT7T
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso32588215e9.0
        for <linux-sh@vger.kernel.org>; Sun, 06 Dec 2026 15:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796600360; x=1797205160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vPuF7QQLxJaJMmw5FwyjU+9ciGhQpUFaTkSepGpVRuc=;
        b=hw0kTT7Tioj9Mj82fF22Npj+WEke4OKEMQBkLrvwomNGcAluy57NoTB5CkvIg140X+
         nB94ROH4sFrdFFvpiHRP8qSbfVoSUo1kX+6NDcMqaqwG2HSVR/QEftkuzLDDE9Qk/giN
         CjUfh4Mp0Rw3ImcWLgfhyPD73pYlPlBBHOd5/ASVn0zieyNHvxh7dXbzZ0rxIOTLrqyt
         FEet4lLKkd6Ul2PzEcuJnpi/E1N0zFY2hC4ImbyooT7KSsW8SWrAnyoUSgS3C/uD6J5C
         7CGEmlhqDw7Wy4G3rr78A0hXFQzn7sDgPWjIFzoNakOSIouqxJ0PT/Yhh0o1iqRz/x1T
         2jTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600360; x=1797205160;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vPuF7QQLxJaJMmw5FwyjU+9ciGhQpUFaTkSepGpVRuc=;
        b=dWcJL7yB1DWpyYiOtLVReZKcQ+waiYxtrkCgoaMWG926pIuAnJ04pBX47urulwVqKu
         JIZlWgOng3WpLcTojV7/FG7crbgZ8gEI+RGEabs6/EGPvZzS/ZKmgJExfom989As/dVy
         y2YRbhsCNL9u7yn0+IDLKy+3aBDeLzMf2eZcmzupvBncqMAB7BQx5q69dnU0LnYS7ylT
         GACYU63dg4cqosOVQVLmi/bnn9W3McXyu0BLIygcbudfW9CX1cRnj9B9jT6AJ3b2ei/B
         hnUqMXLFed1dpqcZ/1dxE9JgVrINzvhqBfH+eZ/LOiY87UGM17K0tnKOMFlj+1pKWYrn
         BDQQ==
X-Forwarded-Encrypted: i=1; AL+hErGsf25Z7HAu8HAcgbEx2+icdDzTMASltXbib+jijGG3TAtCJTGRqg9+5tDWuPiP0zY+LBZQ57mtUQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8r2MW/K6hp1UV5cnomapBcNbl9jVLe1Q40OBpGNPPi/nsiGPca
	0U1LBzhIipZa7th+7js+zf2B7yaTV4Qi45xpdP1S8j/avvZdmEzV5Y1L
X-Gm-Gg: AZFdTZfddGZ3wVZkqI6iswboXMDSGbIwezzxlq1sGTQzDm/L/AZMnisNyf/U2zXgWNc
	OpVK9ewaMBD+VvKvZImmBG1w06eqRsmmbkQ6nK++lqLgms3rr8foWqXRELT3Q7akaRhPPkrMif4
	zzwv/ca4COOhZzTubyCLpq0/TJlHVt5eDsxZ/RKIiq9w8f6WvBG3F78qrDl+XxiadlNi3+tOKWX
	/ObVSAlGJug9CEENwXcbJJacgwsRRggICA2PPWrBGpcCabwtcHT99Pyuu76Kk/FFBjXI/cuKmpQ
	nJmGxnqeYn+zaphQSBdjfe4hjU3Ok63VbhDz1/ERW/U21/dORtdqhBOuBLfwcGXoVSUCBgqIcTj
	wDq32VE61BZba3Pco2+eLRtrfw844VokpJ5zKTrA/5Kf8SLFKVZ/KitwjUMfP5Uckfq5+mbBvCD
	klqzFZrluF+U+Zk7VBJPG7Pl7IlyAZEK37tkXw7BH6SJSiYqkwb2YdWxpKFxmilTHFrUuVo8q16
	EjXzlreqyuZCz7S1VpMXWqzc8qO6AsBrmB6/CxhudxvdcYRg+Dx8v2L830iMiq9+R5lRwEGMg1E
	hx9Yj0T4o0QadjIBx+yBSdeui9sg33xEGgmIbloNYuao2jF7io/QEmvujYiAqqbVAlKrIpu1PT7
	yW/ZyO86Pt9ffAu2B3bI/RjyCq7ea2o9yGsgG
X-Received: by 2002:a05:600c:37cd:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbeb89471bmr195735465e9.7.1796600359776;
        Sun, 06 Dec 2026 15:39:19 -0800 (PST)
Received: from nixos-office (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c1104sm117723415e9.2.2026.12.06.15.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:39:19 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: ysato@users.sourceforge.jp,
	dalias@libc.org,
	glaubitz@physik.fu-berlin.de
Cc: arnd@arndb.de,
	geert@linux-m68k.org,
	linux-sh@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] sh: cleanup dead head_64.S
Date: Sun,  6 Dec 2026 23:39:15 +0000
Message-ID: <20261206233915.3613110-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arch/sh/boot/compressed/head_64.S has been dead code since
commit 37744feebc08 (“sh: remove sh5 support”) when the Makefile made
head_32.o build unconditionally.

Geert and Arnd agreed during review of that patch to delete this file [1],
but it seems this was accidentally missed.

Link: https://lore.kernel.org/all/CAK8P3a1gestyLni0Jem56=u6u=StN2VzSi_2osqRVSkGfO5wYw@mail.gmail.com/ [1]
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/sh/boot/compressed/head_64.S | 159 ------------------------------
 1 file changed, 159 deletions(-)
 delete mode 100644 arch/sh/boot/compressed/head_64.S

diff --git a/arch/sh/boot/compressed/head_64.S b/arch/sh/boot/compressed/head_64.S
deleted file mode 100644
index 9993113c6713..000000000000
--- a/arch/sh/boot/compressed/head_64.S
+++ /dev/null
@@ -1,159 +0,0 @@
-/*
- * This file is subject to the terms and conditions of the GNU General Public
- * License.  See the file "COPYING" in the main directory of this archive
- * for more details.
- *
- * arch/shmedia/boot/compressed/head.S
- *
- * Copied from
- *   arch/shmedia/kernel/head.S
- * which carried the copyright:
- *   Copyright (C) 2000, 2001  Paolo Alberelli
- *
- * Modification for compressed loader:
- *   Copyright (C) 2002 Stuart Menefy (stuart.menefy@st.com)
- */
-#include <asm/cache.h>
-#include <asm/tlb.h>
-#include <cpu/mmu_context.h>
-#include <cpu/registers.h>
-
-/*
- * Fixed TLB entries to identity map the beginning of RAM
- */
-#define MMUIR_TEXT_H	0x0000000000000003 | CONFIG_MEMORY_START
-			/* Enabled, Shared, ASID 0, Eff. Add. 0xA0000000 */
-#define MMUIR_TEXT_L	0x000000000000009a | CONFIG_MEMORY_START
-			/* 512 Mb, Cacheable (Write-back), execute, Not User, Ph. Add. */
-
-#define MMUDR_CACHED_H	0x0000000000000003 | CONFIG_MEMORY_START
-			/* Enabled, Shared, ASID 0, Eff. Add. 0xA0000000 */
-#define MMUDR_CACHED_L	0x000000000000015a | CONFIG_MEMORY_START
-			/* 512 Mb, Cacheable (Write-back), read/write, Not User, Ph. Add. */
-
-#define	ICCR0_INIT_VAL	ICCR0_ON | ICCR0_ICI		/* ICE + ICI */
-#define	ICCR1_INIT_VAL	ICCR1_NOLOCK			/* No locking */
-
-#define	OCCR0_INIT_VAL	OCCR0_ON | OCCR0_OCI | OCCR0_WB	/* OCE + OCI + WB */
-#define	OCCR1_INIT_VAL	OCCR1_NOLOCK			/* No locking */
-
-	.text
-
-	.global	startup
-startup:
-	/*
-	 * Prevent speculative fetch on device memory due to
-	 * uninitialized target registers.
-	 * This must be executed before the first branch.
-	 */
-	ptabs/u	r63, tr0
-	ptabs/u	r63, tr1
-	ptabs/u	r63, tr2
-	ptabs/u	r63, tr3
-	ptabs/u	r63, tr4
-	ptabs/u	r63, tr5
-	ptabs/u	r63, tr6
-	ptabs/u	r63, tr7
-	synci
-
-	/*
-	 * Set initial TLB entries for cached and uncached regions.
-	 * Note: PTA/BLINK is PIC code, PTABS/BLINK isn't !
-	 */
-	/* Clear ITLBs */
-	pta	1f, tr1
-	movi	ITLB_FIXED, r21
-	movi	ITLB_LAST_VAR_UNRESTRICTED+TLB_STEP, r22
-1:	putcfg	r21, 0, r63		/* Clear MMUIR[n].PTEH.V */
-	addi	r21, TLB_STEP, r21
-        bne	r21, r22, tr1
-
-	/* Clear DTLBs */
-	pta	1f, tr1
-	movi	DTLB_FIXED, r21
-	movi	DTLB_LAST_VAR_UNRESTRICTED+TLB_STEP, r22
-1:	putcfg	r21, 0, r63		/* Clear MMUDR[n].PTEH.V */
-	addi	r21, TLB_STEP, r21
-        bne	r21, r22, tr1
-
-	/* Map one big (512Mb) page for ITLB */
-	movi	ITLB_FIXED, r21
-	movi	MMUIR_TEXT_L, r22	/* PTEL first */
-	putcfg	r21, 1, r22		/* Set MMUIR[0].PTEL */
-	movi	MMUIR_TEXT_H, r22	/* PTEH last */
-	putcfg	r21, 0, r22		/* Set MMUIR[0].PTEH */
-
-	/* Map one big CACHED (512Mb) page for DTLB */
-	movi	DTLB_FIXED, r21
-	movi	MMUDR_CACHED_L, r22	/* PTEL first */
-	putcfg	r21, 1, r22		/* Set MMUDR[0].PTEL */
-	movi	MMUDR_CACHED_H, r22	/* PTEH last */
-	putcfg	r21, 0, r22		/* Set MMUDR[0].PTEH */
-
-	/* ICache */
-	movi	ICCR_BASE, r21
-	movi	ICCR0_INIT_VAL, r22
-	movi	ICCR1_INIT_VAL, r23
-	putcfg	r21, ICCR_REG0, r22
-	putcfg	r21, ICCR_REG1, r23
-	synci
-
-	/* OCache */
-	movi	OCCR_BASE, r21
-	movi	OCCR0_INIT_VAL, r22
-	movi	OCCR1_INIT_VAL, r23
-	putcfg	r21, OCCR_REG0, r22
-	putcfg	r21, OCCR_REG1, r23
-	synco
-
-	/*
-	 * Enable the MMU.
-	 * From here-on code can be non-PIC.
-	 */
-	movi	SR_HARMLESS | SR_ENABLE_MMU, r22
-	putcon	r22, SSR
-	movi	1f, r22
-	putcon	r22, SPC
-	synco
-	rte				/* And now go into the hyperspace ... */
-1:					/* ... that's the next instruction ! */
-
-	/* Set initial stack pointer */
-	movi	datalabel stack_start, r0
-	ld.l	r0, 0, r15
-
-	/*
-	 * Clear bss
-	 */
-	pt	1f, tr1
-	movi	datalabel __bss_start, r22
-	movi	datalabel _end, r23
-1:	st.l	r22, 0, r63
-	addi	r22, 4, r22
-	bne	r22, r23, tr1
-
-	/*
-	 * Decompress the kernel.
-	 */
-	pt	decompress_kernel, tr0
-	blink	tr0, r18
-
-	/*
-	 * Disable the MMU.
-	 */
-	movi	SR_HARMLESS, r22
-	putcon	r22, SSR
-	movi	1f, r22
-	putcon	r22, SPC
-	synco
-	rte				/* And now go into the hyperspace ... */
-1:					/* ... that's the next instruction ! */
-
-	/* Jump into the decompressed kernel */
-	movi	datalabel (CONFIG_MEMORY_START + 0x2000)+1, r19
-	ptabs	r19, tr0
-	blink	tr0, r18
-
-	/* Shouldn't return here, but just in case, loop forever */
-	pt	1f, tr0
-1:	blink	tr0, r63
-- 
2.56.1

