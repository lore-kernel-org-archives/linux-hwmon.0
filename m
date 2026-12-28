Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472557;
	b=VjWTjMiz++6Ipp1xUVcR7WIH6DtTyKFThiKNcERP4UNjr7aOXM/O+MsAUYC8lCa4ku/e
	 nhITCiGb1v/Y1Bwi9MDd9SLkvsEAVz91TogjPAf24jWHrqygf4daA8XzYX9R6Ce5P4XaY
	 TCWWpkOfuF+REJ0b3R9RkD9dEgbLLzY/k+mgd0ofyNFyKHUYB+0oofLx34z2wNnyg4FVK
	 EQqpSyVg9TG9ErFNF0o0HuXkRl3EKUAsk+JGLGHzf53b4wTag812pugEKo9l1S1vXz6a9
	 pbEE16egTFhs/HJgqlxGGF45+OL+2cqKFnyUrluMXU+CfT22/3I6TmRap59Ld0SILRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZBGQ6B3rA8aiFaaTLbsUpJQrzZhtrLpFTabN4AzJc0A=;
	b=bQCOrxeIv1QET9YuQPYPRfANeN+uZAuph/bZ9zT20T1OQ5eCluOI0BEF19+vttwqPk9f
	 fj/cbzdaoPuY9BLS2gyiyQKNWRu/KpLqc/C1KhQ9hYm9ZL/aoIj2X1NnmYWGqul6qQkWz
	 cp30s2uRHQP6soDHUUQCom5C9cjOuDoBo1CmLgJhI+RTjjVs93t2Q13rEohpvWxi+OXMJ
	 yzeIKsAe7dBsr3BQ6nryjmn6xEs/LfKojcrAIFzfNeqRd5a81vUALhEuXVf/dTAYbqsVC
	 dNHBkuhqzd6FJOUra1HdV0DRm6oecesiqOEk0vq5UoEXPt4yUv/i/jmnVMNF/yJ5Y/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiitzVd8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2945C606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 15:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiitzVd8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472556;
	b=pjB/hgpFft6zCsS+4Wmzc2yOB8HCtve8Y4Y9hy2tfctHpkmlxW+XZIqvq0zoYGh9eSoU
	 XS9FqZSANeOQCpcURnojHTfmliXjjWQgQGLbEDcuosd6jBonXrW7L4tanTLUw0k3KH0iU
	 sodhzFQegwG0BdXrAGKZrz90m3PlVOl+kkF4teCKN0nmdNiHNYtxTUeQaEYALd9/Ho/aZ
	 UwTqF8OQ+igaS0Ba+oiCLFSC3EKIfHquR56I8MNw0AH79nBFWoFOa4+xDJm4+IJagfi1r
	 zwpLhmYH77xgRUSV8y7dy3KkMNEe3ntTVPLYi0kzMvsfDg41SNo8W62T5MXm/tf7e/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472556;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZBGQ6B3rA8aiFaaTLbsUpJQrzZhtrLpFTabN4AzJc0A=;
	b=TPiqD8G8ZBPSHqQOB6h7jF/Z5vyOB6CGTIfEXYHsoLnic1qathRjuDWMs6jQZjjH8VsC
	 9K83CX2iVykrDWvHebVM8qzQNaf1i9MhvREpLVlPC3Yvhy9tgoGurG3mXxEyRdsW/QnpM
	 QJG3C7KwR/uM+amWwBBDT8dpFf17fmwtE18wW4c1yzyE/klrPRN0C/d7PygUX20XlpP+5
	 QXFaq9YqQyieurBJjq/uunH9RBU/IG1Z9DfrHX5SXVZDzs9pzmpZi6eNmMJa3jfD38YfV
	 8r/xDqKLE9DFQzDp9MWIeOn2Nq03Tq9hrH5WPeml279ztxGzm2kqYW5jFU2zz+Cjvig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D46F1F000D9;
	Mon, 28 Dec 2026 15:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472556;
	bh=ZBGQ6B3rA8aiFaaTLbsUpJQrzZhtrLpFTabN4AzJc0A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TiitzVd8rqVVkubttjbZbcFQ8hMe/0usAK4xIoCR1FtfHF+KXhoC8i+BrzQHI6z10
	 Vb+FklL2+ThTK0kUtedpKz9kudhjQHcCFYUyy8Iu7Fkheqwfwrwg3WFy4nYLLNOA+n
	 YzP1RE8iwfejo0R0tYNyxHjOZhvvlkKAbWPWppWzMmUJF9Gjk4JguM3XCBfRoGxO0J
	 LjcFJtCQHJScFh6CmujN4WBvqXMmiXvzjEWGhyxKy0oxagGdWgfHnXiH5pMiREMBgo
	 5Eo0olMxMZikUfcn6yYbd9vFnOkUiaWbalRvnBaWnn5R9AwEdeufdyaUjUjlVzjZyK
	 rvzuPkYg+ec4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF782583A4;
	Mon, 28 Dec 2026 15:42:35 +0000 (UTC)
From: Tom Fitzhenry via B4 Relay <devnull+tom.tom-fitzhenry.me.uk@kernel.org>
Date: Tue, 29 Dec 2026 02:42:20 +1100
Subject: [PATCH] hwmon: (dell-smm) Add support for Dell OptiPlex 7070
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-dell-smm-optiplex-7070-v1-1-9ffc4795b47b@tom-fitzhenry.me.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDsQB0mkVyldVJ3oSNSQURHEu
 zety7f4/wTlJKzwLE5IvIvKMmeUjwLa4TP3jNJlAxmyJVGNHYeAOk24xFVi4AOdcQat99ZXtq4
 acpDjmNjL8R+/3rd1a0Zu198NrusL/vMIEXoAAAA=
X-Change-ID: 20261228-dell-smm-optiplex-7070-6ff6f4684b27
To: =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openssh-sha256; t=1798472553; l=1095;
 i=tom@tom-fitzhenry.me.uk; h=from:subject:message-id;
 bh=XePexJoT3Czdj1plG5jKE+stU8SEOocP/i2wjnfNn/k=;
 b=U1NIU0lHAAAAAQAAAEoAAAAac2stc3NoLWVkMjU1MTlAb3BlbnNzaC5jb20AAAAgDXehCuTKA
 LHgb0dV4iN0i0u2llSZLYgKMx+YPQY94aMAAAAEc3NoOgAAAAZwYXRhdHQAAAAAAAAABnNoYTUx
 MgAAAGcAAAAac2stc3NoLWVkMjU1MTlAb3BlbnNzaC5jb20AAABAibffp3Eo2xDqGnyknrofgxU
 RkWX7OQIFG9b8jwAHqTd2P4vTDxMDF4rcwhH84D4XhlRX3vJc2KN5YRF7DYr9AAEAAPMQ
X-Developer-Key: i=tom@tom-fitzhenry.me.uk; a=openssh;
 fpr=SHA256:iW7ZhkItpYkdkVqq2vhEns5lEAcinyFe0f7Wyyt9NdA
X-Endpoint-Received: by B4 Relay for tom@tom-fitzhenry.me.uk/default with
 auth_id=2025
X-Original-From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
Reply-To: tom@tom-fitzhenry.me.uk
Content-Transfer-Encoding: 7bit

From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>

Add OptiPlex 7070 to i8k_dmi_table so the driver loads without
ignore_dmi=1.

Signed-off-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
---
Drafted and staged with AI assistance (Antigravity); reviewed and tested
on a Dell OptiPlex 7070.
---
 drivers/hwmon/dell-smm-hwmon.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
index 5963f908972f..38cd60af1fcb 100644
--- a/drivers/hwmon/dell-smm-hwmon.c
+++ b/drivers/hwmon/dell-smm-hwmon.c
@@ -1326,6 +1326,13 @@ static const struct dmi_system_id i8k_dmi_table[] __initconst = {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex 7080"),
 		},
 	},
+	{
+		.ident = "Dell OptiPlex 7070",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex 7070"),
+		},
+	},
 	{
 		.ident = "Dell OptiPlex 7060",
 		.matches = {

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261228-dell-smm-optiplex-7070-6ff6f4684b27

Best regards,
--  
Tom Fitzhenry <tom@tom-fitzhenry.me.uk>


