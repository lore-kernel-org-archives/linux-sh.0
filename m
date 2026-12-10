Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930933;
	b=zfUJv7l5IUjx2frHXmZi7n2xu3eYrGgALSxwjK1OQOxf74crPPKts4Faq2uKcPKv7kK4
	 qYuY3PRVDh8TxaaSCQOzmw5tJg5dGBS+at6bUmxwxU7gS/89OIDXEiOo5AteGjnKT9nnb
	 mfHtyyV6EQCybj7QV4kyHREo51PV3qrFMnDxA+FWAtj3zIfDhjhhNVZOh8emombYEmJUn
	 z5sJtZMTvlasE8IszviLg0DYiwO/OOA1LYIMNX3FvXI9YwbO0nQY7N7wzKEIVZPS78vCR
	 xFp8VUZh1yLDpzl7OhQ6PpLytNfXgDg8egf0ipxHCgKnM7Tu3F39vVbOZXgFLiHjwiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Cpka63E+3eHZG75eI6oTAIFhWBGSDAi7xIQkWuYuF2U=;
	b=yhbwKU6T7jJ8hWImcy8KDmf5KRJHD+wH1QYyYE5/PiKPj5UQFMEKWcgA9/ubph4xsGQc
	 2dtkY4kIpRW60SqkJLEjbh9+UesoidUimFK2RiUjHIBOfXX4umo+etiY8aXFrAk6jrYzE
	 d2Zzft16PzTgy896hknkugW/eR+yqR60HrX+uDOwAL4qkAoC4IsYnkwUMWmIlnqWVy/3D
	 BIpllnI9y3K/2BUWDc6u7u3kO5kmJn3Jjbk/P52DoXl5yW2kFuRC1EXo6GOIPNQqc6xGQ
	 7ZK9tbnHHlKdj4XvThqnFNrM2qb7KAwpmOltJrQBh9go+qdoJPVGjSo/vIZNN1Wc4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Klty6oyh;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D4060A3812
	for <linux-sh@vger.kernel.org>; Thu, 10 Dec 2026 19:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D4060A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Klty6oyh
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4cde21f3efcso6121fac.3
        for <linux-sh@vger.kernel.org>; Thu, 10 Dec 2026 11:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930932; x=1797535732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cpka63E+3eHZG75eI6oTAIFhWBGSDAi7xIQkWuYuF2U=;
        b=Klty6oyhEoLbo/ynRQLLTm8/ylCB7Y/IVpmS6+XVqeDTbg2JnCasLDiSEmPRfu3N5V
         mvdXTJ9rtTE0P6ohL6xHwE6FCrERbJ4UoEONGUe4Cq5MKj4iq+3c6WBxgLVyAvA5oRRa
         VaZwmH+fcENyM1gH7zXpWOgYlDQDgX2931UMoLcApwiWsZFuRbyDa1l4GWoiJBUfSAgi
         3VHWykcCotnsdx3OEJW6f+QLt8GV5/N3j+M0nsMrA+nNJP6NF3ZhPioowuFivFNuNiXM
         ts3RpwSdYbwpaYW8unZYbC+huJL7+2t4n8vwZUHdD1YyCcYhHUi4K2w09kOTW8o6m6fK
         5Gyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930932; x=1797535732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cpka63E+3eHZG75eI6oTAIFhWBGSDAi7xIQkWuYuF2U=;
        b=dy4PNBcP+VVXdWqWA7uxrCTb4mrbs8CcWLWmV+cR3XpMvMEqKnPpAU8hTfkl/RKVR5
         QCI3sQVQkDlrFinpQ2AK3euuP+UmyVGe4c8kdFn0NLtPHfa4sq1N+0iPQ1s1k1gGsJk6
         uzaO6k13SrsZoHJcR4vHvL1xBZN5zUT4j/Gql1fawPLuaVCOIbYTWm7qczTEWfx4XXVR
         Qcvbv4vb6HRXXe+wdNZNn4TUJRx8drvi6bFeXcTb/wjl5nq+UHfJCV9g6aFpwW0sg+Nq
         oLRnCQ2Px2WMngXaHnaxlQ2ZRFloJMfhoO6GZ1kKnmGUvZQ2exmR9Ge4Mr9G6nSXQteM
         gW8Q==
X-Forwarded-Encrypted: i=1; AL+hErHxAAS90k2LOgnKclGVOfK0Zl/L1/mgo2OAgNBuoNr/W1tTj9MlB148g4d993M5RDvxsXwJuQEsUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnMO0WixXZCoPJJ/brjV+9t564zQs0+1QF0nKY5LsAX6uthpuu
	FV7Pm+04o1d+te7qiYdl/TFfuqP0DxCii90PUfWR6n7r06XcRMY6AyS1
X-Gm-Gg: AZFdTZfcTwpvXLkhKES1Ae72exepX8oZ7gOLfWo4H5+M2MeJtaLX27mbTjhQkuvJnND
	Ejf0A8t3g78dHBjGZC2Lg9ocJAbtu6FtpNU1dGTEFUHNx7XUho0R9z5vYtVrVBumqucMQHhFQdk
	od9j7GAdLO0vj5lIgLV8Qp91eT7Obm3jFMtNz6MCWlgVapx8Gzo32FwqCmwd0J7cc9MIBpJw4LG
	sG+imz9VbbLhaLeqHTQ7aMQAiUnwuuK1Iv+JT2lQgOYnumFW8Q3ncOx8ITltZaEbQTKrM7J+2ZW
	+S+fHfB9micS2OGoXu2rA0S4FDAr6UcftjjCtFxnNsJdHzS/KgPRnhdQVYB1BR4/si1rGw0MiZs
	AA5WDqLnRfut86oQUF+rRcBhDFyimW7TyfHTL9a28/i/ABxCtklS7mKmAg8QFyneZlddk5nxCx5
	KlDsLs2BoDr2WOEsYN6XQVVMvH5TOW/1G39V1ez/bVkDZNzF2PNO++qAo4fxnApYGB70xWfZZqW
	ImsXioZOx9oA2Ubryumf3MhFxgCsHD9/rtGZvu4HmrZyxn+eGre4h8oXdHe8vi+2srn+94AXMut
	tfCHv6QKik/+Lr8Z7wGp89GKusGItEwaHcmmDfE1zmDgWclkBQIg0ZJKPpYWgPD8LuAJ6dEHGJr
	LoP2p9sehftEA0OPoVoF+BzkS2ckmF59dkV+SAI3qDSyoZX3qfloVscheEKIzEUMCVuVQw9ZgAP
	gpk+3ObKPP4A73PFMLIi+RSMNRIffbHIx9Oac/h4wCgedW3slZzSsNlhh+LHztJgNnW46aMLZtQ
	K+b
X-Received: by 2002:a05:6870:b020:b0:4bb:350c:c1d2 with SMTP id 586e51a60fabf-4fac3481f97mr104679fac.29.1796930932266;
        Thu, 10 Dec 2026 11:28:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:36 -0700
Subject: [PATCH v2 6/8] tty: forward io_uring commands to drivers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-6-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

TTY file descriptors share the TTY core file operations. Add an optional
tty_operations callback for io_uring commands and dispatch it on TTY
and console file descriptors, as for ioctls.

Reject new commands after hangup, but forward cancellation of outstanding
commands to the driver that accepted them.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/tty_io.c       | 35 +++++++++++++++++++++++++++++++++++
 include/linux/tty_driver.h | 15 +++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index ce4702a44d75..cdd7e7134bbc 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -90,6 +90,9 @@
 #include <linux/ppp-ioctl.h>
 #include <linux/proc_fs.h>
 #include <linux/init.h>
+#ifdef CONFIG_IO_URING
+#include <linux/io_uring/cmd.h>
+#endif
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/wait.h>
@@ -456,6 +459,29 @@ static void tty_show_fdinfo(struct seq_file *m, struct file *file)
 		tty->ops->show_fdinfo(tty, m);
 }
 
+#ifdef CONFIG_IO_URING
+static int tty_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
+{
+	struct file *file = cmd->file;
+	struct tty_struct *tty = file_tty(file);
+
+	if (tty_paranoia_check(tty, file_inode(file), "tty_uring_cmd"))
+		return -EINVAL;
+	if (!tty->ops->uring_cmd)
+		return -EOPNOTSUPP;
+
+	return tty->ops->uring_cmd(tty, cmd, issue_flags);
+}
+
+static int hung_up_tty_uring_cmd(struct io_uring_cmd *cmd,
+				 unsigned int issue_flags)
+{
+	if (issue_flags & IO_URING_F_CANCEL)
+		return tty_uring_cmd(cmd, issue_flags);
+	return -EIO;
+}
+#endif
+
 static const struct file_operations tty_fops = {
 	.read_iter	= tty_read,
 	.write_iter	= tty_write,
@@ -464,6 +490,9 @@ static const struct file_operations tty_fops = {
 	.poll		= tty_poll,
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= tty_uring_cmd,
+#endif
 	.open		= tty_open,
 	.release	= tty_release,
 	.fasync		= tty_fasync,
@@ -478,6 +507,9 @@ static const struct file_operations console_fops = {
 	.poll		= tty_poll,
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= tty_uring_cmd,
+#endif
 	.open		= tty_open,
 	.release	= tty_release,
 	.fasync		= tty_fasync,
@@ -489,6 +521,9 @@ static const struct file_operations hung_up_tty_fops = {
 	.poll		= hung_up_tty_poll,
 	.unlocked_ioctl	= hung_up_tty_ioctl,
 	.compat_ioctl	= hung_up_tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= hung_up_tty_uring_cmd,
+#endif
 	.release	= tty_release,
 	.fasync		= hung_up_tty_fasync,
 };
diff --git a/include/linux/tty_driver.h b/include/linux/tty_driver.h
index 26fd80dc39e2..fdd5334f507f 100644
--- a/include/linux/tty_driver.h
+++ b/include/linux/tty_driver.h
@@ -238,6 +238,17 @@ enum tty_driver_subtype {
  *
  *	Optional.
  *
+ * @uring_cmd: ``int ()(struct tty_struct *tty, struct io_uring_cmd *cmd,
+ *			 unsigned int issue_flags)``
+ *
+ *	Handle an :c:macro:`IORING_OP_URING_CMD` submitted on a TTY file.
+ *	When %IO_URING_F_NONBLOCK is set, the callback must not sleep. Return
+ *	%-EAGAIN to have io_uring reissue the command from a blocking context.
+ *	A driver that marks a command cancelable must also accept
+ *	%IO_URING_F_CANCEL after hangup, when the port may no longer be live.
+ *
+ *	Optional: called only if provided, otherwise %-EOPNOTSUPP is returned.
+ *
  * @set_termios: ``void ()(struct tty_struct *tty, const struct ktermios *old)``
  *
  *	This routine allows the @tty driver to be notified when device's
@@ -468,6 +479,10 @@ struct tty_operations {
 		    unsigned int cmd, unsigned long arg);
 	long (*compat_ioctl)(struct tty_struct *tty,
 			     unsigned int cmd, unsigned long arg);
+#ifdef CONFIG_IO_URING
+	int (*uring_cmd)(struct tty_struct *tty, struct io_uring_cmd *cmd,
+			 unsigned int issue_flags);
+#endif
 	void (*set_termios)(struct tty_struct *tty, const struct ktermios *old);
 	void (*throttle)(struct tty_struct * tty);
 	void (*unthrottle)(struct tty_struct * tty);

-- 
2.53.0

