Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797204306;
	b=zMewooYY5DGc8esDA0jYKhSXWpNzsoOXEpyB39Dbdxlxr5Iwy+AXLuwn7hJYeOkP7Okd
	 Xv46740d6EkawOtUNW8WpFuJ6rXfD/C6gLE2muTL+Q/D6sepfBCxBJy+DJjcT0RXdwZBL
	 iQ2ZqmL9qRaY//dwwYiy1gm4veWHNCATMA5FZ8jEQvbgT/ni4bhjrpIeYuTbDy4rhC/Ko
	 xxQlzFwIo+r3WJGiyfygEKfjwJzE6HkqPuWJIuyT7TATlx5vmMFGMl6czxegSozkZSF14
	 6LznvIAd6hQG9MNe2SJNj60LV76W9iFoytQaZlEeknNDsb3YRbePpEWKBEpJQwi/0HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204306;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2QSWjkcA/0Je3l0vFWGHs346FwYNioVByeNTDcyhF+Y=;
	b=eYGuDcySZ/I9va2cQpYDfYcMNM5Y0epegeBBa3GYs4BsqXdMv/iDrYhVe6M9sd2XuATn
	 utAjRlJRlk0sa8dju4KOzhXHgx1gjm5xjXjkild+++/OS9+5KxUbDNtqOK3Hmj4N5pSLW
	 EO/ig7i1l4ra60tBCXczFkJyu3kgRHgN8Fd9aCHOojbpMbgbwNGRuX4XYaTH+Ux23FFC4
	 7hh6W6slOlqVnN3DKhwm95xNh4dsviQJkZqMDzqKUiubpcQrqaRJuhXObiRaSwoqSK5vb
	 KTRb2ILZtfOO7YKtm7Hl7gKOz07K9WHMWMQ/lFAf9pwNAlKh5xgZfJ//Z1Zy4TKvVoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQMYIEw7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20073606A31D;
	Sun, 13 Dec 2026 23:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQMYIEw7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797204305;
	b=EVCFuQAOVIIPWCrvZinuthyYwtRCft7HOAz5CJCs780iUzIuVMvf3IV2syFvedq05bes
	 Qx1vDa4tBPRNNtiZMw8cWbhr86w37g0PB8EUH3GrRCpaBZyOCXiZm1AY6iv2gHDJG9yOR
	 +2K0L5d90bfDahGfT33bMotOvGNYSBmdmHZRVsWVNvm9cmgy1kctsewjnH0QpNLcY10wa
	 85ZU7VAmIT14R7v/Of6sHg11Fu4vuP9ZCZ2WHv2dLwHXFC+MApnsRHDyMZjgIGIFeXTRF
	 noFNQY5YQr0wAjQcwQUYhXSWUu3RmmGOxDw5UcBQ1lZhFwhvXJUrPR42hTvwHXxEpNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797204305;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2QSWjkcA/0Je3l0vFWGHs346FwYNioVByeNTDcyhF+Y=;
	b=lrySyngluQ/Twj7kDNabKkvI3zJaMroVx0DJXy1va/G0GijKMxMJ354fWAtBQqTEij3J
	 aTlJH9XrXnKCzLqgAlT5EaKfc8wxlH7RFcukJm0lJ7XJFQjR15qlrc2ALX712AvpkORoG
	 0gUOn2tuE3jG+E+15z3lmwSSvSHyGiLSDdHSPtu7amXM63NYcdv/PzmxumFdUmmOFEgyn
	 Eu0v39cA6KbQq0iK391oHZ98JKv1tHwmFDDeVKSXGj7W7fmYP0JJY2EIth85PYXlkj42o
	 HkvPlf2g1awUJa7ntUk/oFSgAThLEaj6TXb1Nk1SCdeV0NO9TyUk6rGXEeKISuhfM6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D5BC1F00936;
	Sun, 13 Dec 2026 23:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204305;
	bh=2QSWjkcA/0Je3l0vFWGHs346FwYNioVByeNTDcyhF+Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HQMYIEw7w9+I3G2BpXrrh8pBKlaJxqNBOLhfFMW+thPlqYW0zODoI8o3gOrnxtaje
	 iVRS0qBZPVEZn/SaiO3iGfNh4JFMnasQPqUxh2vLEj3vCDDdpIrBVP2KD/6XgZ9rKn
	 nLGNOPLC/8IOiyhLmu2w57SoD1D9Q6G4qYY2iXGkiDfHlxSnjjHz6Qmi0S/GEvrjiO
	 Oa7fawDmcjza1vizTB/rZCLC5+/0WyUFHAa0MYBIIJLURa0TnhJmTCKbmQBl3e+vfH
	 A/d6X3ZlBunH+/DvQQfQf8/6pnaf8lt8Tr08b3Kg1BlsydlgOSG7ry+PId/mRjPiaB
	 5nZQxL3BPLZCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 828EA53770;
	Sun, 13 Dec 2026 23:25:04 +0000 (UTC)
From: Colton Pawielski via B4 Relay <devnull+colton.pawielski.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:25:05 +0000
Subject: [PATCH] io_uring/memmap: give ring mappings the kernel's cache
 colour
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-upstream-io_uring-mmap-colour-v1-1-6411733081b5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFApH2sC/x3MSwqEMAwA0KtI1gbaCg7MVUSk1ugE7IfUiiDe3
 TLLt3k3ZBKmDN/mBqGTM8dQodsG3M+GjZCXajDK9NroDkvKh5D1yHEqwmFD721CF/dYBJe10/O
 HVD8rB/VIQitf/38Yn+cFmXeBzG8AAAA=
X-Change-ID: 20261213-upstream-io_uring-mmap-colour-df31b7e06b0c
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, Helge Deller <deller@gmx.de>, 
 linux-sh@vger.kernel.org, stable@vger.kernel.org, 
 Colton Pawielski <colton.pawielski@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797204304; l=5069;
 i=colton.pawielski@gmail.com; s=20261021; h=from:subject:message-id;
 bh=IHv5PqAAczHtDz4wUhd0w3jwjWbhspuPRvoFz/mqaBg=;
 b=i/sn30igqzkO1PI03Plr5iJOIHT1y5DvKGkwLhkQ+VC8JuKJsf2lygssigVePaKIrT4v6kCzE
 uoTscZO3fOHBhnw2Y50cqfPtkBJvk/YSSzlMffV3jFlizGDMcsq4Irl
X-Developer-Key: i=colton.pawielski@gmail.com; a=ed25519;
 pk=QFoKkkRiV70QY509+evUr/DtmgPqjU3fLV0TaScMuE4=
X-Endpoint-Received: by B4 Relay for colton.pawielski@gmail.com/20261021
 with auth_id=1266
X-Original-From: Colton Pawielski <colton.pawielski@gmail.com>
Reply-To: colton.pawielski@gmail.com
Content-Transfer-Encoding: 7bit

From: Colton Pawielski <colton.pawielski@gmail.com>

io_uring_get_unmapped_area() gives the architecture a NULL file and
MAP_SHARED so that, on CPUs with aliasing data caches, the user
mapping of the rings gets the same cache colour as the kernel's
mapping of the same pages. The colour comes from pgoff, but pgoff is
only set to the kernel address on parisc (SHM_COLOUR). Everywhere else
it is 0, so architectures that colour shared mappings by pgoff (sh,
mips, sparc64, arm with a VIPT aliasing cache, ...) always place the
mapping at colour 0, whatever the colour of the kernel address. This
affects every region mapped through this path: the SQ/CQ rings, the
SQ entries, provided buffer rings and zcrx regions.

On an SH7751R (32 KiB 2-way D-cache, 16 KiB per way, 4 KiB pages),
whenever the colours differ, the kernel and the application use
different cache lines for the same memory: io_uring_enter() does not
see the SQ tail the application wrote and submits nothing, and the
application does not see the CQEs.

Pass the kernel address as pgoff on every architecture, as the comment
above it already describes. Nothing changes on parisc, which already
got this pgoff. Architectures that do not colour shared anonymous
mappings ignore pgoff when there is no file.

Tested on an SH7751R (I-O DATA LANDISK). Before, NOPs on rings of 4
and 64 entries did not complete in most runs, while rings of 256
entries and more happened to work, presumably because their memory
comes from higher-order allocations, which are 16 KiB aligned and so
have colour 0. With this patch, rings of 4 to 4096 entries complete
batches of NOPs and an IORING_OP_READ with the expected user_data and
results.

Fixes: 32832a407a71 ("io_uring: Fix io_uring mmap() by using architecture-provided get_unmapped_area()")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
---
Reproducer: before this patch it failed in 3 of 5 runs on the SH7751R
(it passes when the kernel's ring page happens to have colour 0);
after it, every run gives "io_uring_enter() = 1, CQ tail 1, user_data 42".

  /* Submit one IORING_OP_NOP and check that it completes. */
  #include <linux/io_uring.h>
  #include <stdio.h>
  #include <string.h>
  #include <sys/mman.h>
  #include <sys/syscall.h>
  #include <unistd.h>

  int main(void)
  {
  	struct io_uring_params p;
  	struct io_uring_sqe *sqe;
  	struct io_uring_cqe *cqe;
  	char *sq, *cq;
  	int fd, ret;

  	memset(&p, 0, sizeof(p));
  	fd = syscall(__NR_io_uring_setup, 4, &p);
  	if (fd < 0)
  		return perror("io_uring_setup"), 1;
  	sq = mmap(NULL, p.sq_off.array + p.sq_entries * 4, PROT_READ | PROT_WRITE,
  		  MAP_SHARED, fd, IORING_OFF_SQ_RING);
  	cq = mmap(NULL, p.cq_off.cqes + p.cq_entries * sizeof(*cqe),
  		  PROT_READ | PROT_WRITE, MAP_SHARED, fd, IORING_OFF_CQ_RING);
  	sqe = mmap(NULL, p.sq_entries * sizeof(*sqe), PROT_READ | PROT_WRITE,
  		   MAP_SHARED, fd, IORING_OFF_SQES);
  	if (sq == MAP_FAILED || cq == MAP_FAILED || sqe == MAP_FAILED)
  		return perror("mmap"), 1;

  	memset(sqe, 0, sizeof(*sqe));
  	sqe->opcode = IORING_OP_NOP;
  	sqe->user_data = 42;
  	((unsigned int *)(sq + p.sq_off.array))[0] = 0;
  	__atomic_store_n((unsigned int *)(sq + p.sq_off.tail), 1, __ATOMIC_RELEASE);

  	ret = syscall(__NR_io_uring_enter, fd, 1, 1, IORING_ENTER_GETEVENTS, NULL, 0);
  	cqe = (struct io_uring_cqe *)(cq + p.cq_off.cqes);
  	printf("io_uring_enter() = %d, CQ tail %u, user_data %llu\n", ret,
  	       __atomic_load_n((unsigned int *)(cq + p.cq_off.tail), __ATOMIC_ACQUIRE),
  	       (unsigned long long)cqe->user_data);
  	return ret != 1 || cqe->user_data != 42;
  }

IORING_SETUP_NO_MMAP rings are still incoherent on aliasing caches:
the kernel vmap()s the user pages at an unrelated colour, and on the
SH7751R the rings only work when the user memory starts at a 16 KiB
boundary. This patch does not change that; one option would be to
refuse NO_MMAP (and user-provided buffer rings) when
cpu_dcache_is_aliasing() is true. I can send that if it is wanted.

The bug was reproduced and the fix written with the help of an AI
coding assistant (Claude). I have reviewed the change and run the
tests above on the hardware.
---
 io_uring/memmap.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 8d88fc7221afa98af4379240b637ed16719ba660..630eb60acf1fff6783f000b403c90d702ce4d598 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -385,10 +385,9 @@ unsigned long io_uring_get_unmapped_area(struct file *filp, unsigned long addr,
 	 */
 	filp = NULL;
 	flags |= MAP_SHARED;
-	pgoff = 0;	/* has been translated to ptr above */
+	pgoff = (uintptr_t)ptr >> PAGE_SHIFT;
 #ifdef SHM_COLOUR
 	addr = (uintptr_t) ptr;
-	pgoff = addr >> PAGE_SHIFT;
 #else
 	addr = 0UL;
 #endif

---
base-commit: e1a93c1918306748a44cba93fdb3acc0cbfc2c68
change-id: 20261213-upstream-io_uring-mmap-colour-df31b7e06b0c

Best regards,
-- 
Colton Pawielski <colton.pawielski@gmail.com>


