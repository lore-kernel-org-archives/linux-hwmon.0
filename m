Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.148.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409276;
	b=Iq91gSiPgLC4qJfTVvbgEC0jQH0BWxvKTYbfvFyQODeUZhaxlVazoXeI0wNBUNBte3Ke
	 NXdskgd8w8+4CdhSow4PTCJJIZqE4d9d5vXF0FhvOc5QQjH6kQ9/A/p5tjm9sLAXuZ6vj
	 sjLqOmY+EPMesMQhcqF1xKhX3xLdyCmrDON6kHKSt6VdxaNCJvjv8J4L8LIH9bhHPpene
	 W4JdBRn0lJC4uv1k5MiPZgUbriG6XpcpJebivvKhSsYC0r3szi4rAHClK10DavKmWKh90
	 NTVzVs+dokePzvWRWZkGutdNT2bDnDYqKr0tWCuwL5piTrwGi1Zyi3My2460z4X7yKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FL0Ftwn5Wvlbl4b8+AF4hxHWf+lNAg9Q+zTLJdOpufE=;
	b=mWDxBTJxjWyC91/hM6zewSV5ehkEcwLPvW7ylRzobILHvSwsl9L6Nb6NSZejiPyfWppk
	 dVRxkRCrzBiHKpKz80p9VeLN0xgkkff9KELaUHBnBtYxbUPqmOUvO3xa1mUFY9PFk3mLs
	 JloTpa1mIdcQHa1YoikoQHIWwWDswDulwXrSZNRvORNozji3RqnzGjpso4mTwbRAoWOsF
	 Ott2ZGFsYBCG1Uu29QNMz7v2St10ma9EP5WuU9T+uwFzjK2aoyPdX21Vfv9pJ70kq/m6G
	 xlZWzW8w59zGwX0sufic1DBoF1+1LkY+nPAYY93hA+rZWs4CBoCLvdh4cL5cmBhK6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lenovo.com;
	spf=pass smtp.mailfrom=lenovo.com;
	dkim=pass header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b="Q/iV/I3s";
	arc=none smtp.remote-ip=148.163.148.104
Received: from mx0a-00823401.pphosted.com (mx0a-00823401.pphosted.com [148.163.148.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4588606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 08:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4588606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lenovo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lenovo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=Q/iV/I3s
Received: from pps.filterd (m0464638.ppops.net [127.0.0.1])
	by mx0a-00823401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AuBr3255908;
	Wed, 16 Dec 2026 08:21:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lenovo.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=DKIM202306; bh=FL0Ftwn5Wvlbl4b8+AF4hxHWf+lNAg9Q+z
	TLJdOpufE=; b=Q/iV/I3sBfqzccH1scKseIB7DiKveCkIxtO/pPDjUq/W8zYctT
	IKdaeqYRulkkYfu2r5KmOLRks31Vbc9j9s/vwKzp/5RRiJb1CicBb03WCFIK7Pf6
	ne5d5bO6jYdZ9RljLh8SriBNK4s1FkeEfz5xKku0BTskP2TjYg4XqzBzPZSu7ID6
	+2mAq+26UlKPs2MLwo7yjFX5CcbGhJFf7VgJOMQATg719Ej0j1PSxGZCVPDAHdcs
	/bTERp3czaFOMpZ1/2izKEh1EZsKtzqE4S41TjlLeGGAVM0SmSzvbRzyXNnZcZWE
	e8nWDCxcP3i2tFd0G7liBcn+b/FBw3jL1yew==
Received: from hkglppfpool1.lenovo.com ([103.30.235.218])
	by mx0a-00823401.pphosted.com (PPS) with ESMTPS id 4jhhqex0sv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:21:02 +0000 (GMT)
Received: from hetlppfpool2.lenovo.com (unknown [10.196.132.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by hkglppfpool1.lenovo.com (Postfix) with ESMTPS id 4jq6JG5J1lz9vVNd;
	Wed, 16 Dec 2026 08:18:54 +0000 (UTC)
Received: from lenovo.com (unknown [10.119.171.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by hetlppfpool2.lenovo.com (Postfix) with ESMTPS id 4jq6Lh0yymz18W8ng;
	Wed, 16 Dec 2026 08:21:00 +0000 (UTC)
From: Jiqi Li <lijq9@lenovo.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net, jdelvare@suse.com, lijq9@lenovo.com
Subject: [PATCH v2 0/2] hwmon: Add NCT6692D support for the ThinkStation P3 Tower
Date: Wed, 16 Dec 2026 16:20:57 +0800
Message-ID: <20261216082059.61796-1-lijq9@lenovo.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=RLEmjIi+ c=1 sm=1 tr=0 ts=6b2249ee cx=c_pps
 a=yIlUyoB/d3ZP/uZUHEUQoQ==:117 a=yIlUyoB/d3ZP/uZUHEUQoQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=2RTuljz969oO5usasWGy:22
 a=QJilI6ASod0cdCKXAsqI:22 a=5TUwCBmWapfzl4oNLrsA:9
X-Proofpoint-GUID: RMfUJicD2iReerDgwfNlpKJrJgKz9meF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMyBTYWx0ZWRfX7lQbT7pcLoXF
 rtxR1S5t1ZV1jr+tAWKigjaMTI+4WNpicJ8G93EVx63aJHFT+5Y3eA60WNeSt9TFq5wIoIEHsyK
 1+8mzrNdhxvMTp70eREyqlTgo6AQ0t4=
X-Proofpoint-ORIG-GUID: RMfUJicD2iReerDgwfNlpKJrJgKz9meF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMyBTYWx0ZWRfX8s8xhs3t3LlC
 qXs/frQeYe7MIOmterc+rTrSc2Jj634dOCjVKbnEHTMAyFUhLYlI35xFT6UMDE799cVxRhoSv8p
 6+i0jEoQUmmBRTvgZx9VI+QaVruIgrGJmQZ/mlyiSi3umdqr6nZ9W401eHuRIGD8ergkK4+AVLy
 kV9ob0IIiJ1iFJv74g7x72W7HYWvFwZ+ozO3L9SaqxjesG7rzK528UVbiRc5tsBgDjxzXj0bwGH
 +mxCWFgpMIgsFp1oOppVOrfctLnjvKINGjmcCO2W9xJzLDPrIjEvDa7i5D+/EntaQfe6288teNx
 p3tfTOpi+Mdbn+HJhqmi6BMJtgEsJ+V5so0J0xNxgrmQYaeh1L1sSf4wb/U/xvVOd/P37bm5zlW
 6QdhudMMqgZS9uklnlW/amk4EoVQyh1k7b5l140MH7o0jZsiXpBpySDibKOukgA4o6b5T5D4YK2
 p3FArsNWAZL3kqeEj8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 phishscore=0 priorityscore=1501 clxscore=1015
 malwarescore=0 spamscore=0 lowpriorityscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=-20
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160033

This series adds support for the NCT6692D, the embedded controller on
the ThinkStation P3 Tower (13th generation Core, board 1064).

The controller uses the same shared-memory window mechanism as the
NCT6801D and lays the sensor data out at the same offsets, so the driver
only needs another layout entry, a DMI entry for the board and the
controller ID.

The firmware describes part of that window as

	OperationRegion (DTGT, SystemMemory, 0xFE0B0220, 0x40)

which is the sensor window at 0xfe0b0200 plus 0x20: CPUT, PCHT and
SYST correspond to the channels at 0x30, 0x32 and 0x26, and patch 1
names them after those fields. The remaining channels and the fan
headers are not described anywhere, so those carry numbers only.

Measured on that machine the sensors are in the window at 0xfe0b0200;
the other enabled windows hold no plausible data and are skipped. Under
load the channel at 0x30 goes from 38 to 89 C while the ACPI TCPU zone
goes from 38 to 92 C, and two fan channels ramp from 788 to 2508 RPM.

The DSDT also provides WMI1.WQD1..WQD5, which read the same bytes under
the MWMI mutex, gated by FAAS bit 3. That bit is clear on the tested
machine, so the driver binds and both access paths stay apart.

Patch 2 updates the documentation.

Both boards were tested with the same module: the NCT6801D on the
ThinkStation P3 TWR (board 106f, window 0xfe500200, CPU fan 800 to
2925 RPM) and the NCT6692D on the P3 Tower. checkpatch reports 0 errors
and 0 warnings for both patches.

Jiqi Li (2):
  hwmon: (lenovo-shm-sensors) Add support for the NCT6692D
  hwmon: (lenovo-shm-sensors) Document the NCT6692D

 Documentation/hwmon/lenovo-shm-sensors.rst | 23 +++++-----
 drivers/hwmon/lenovo-shm-sensors.c         | 50 ++++++++++++++++++----
 2 files changed, 54 insertions(+), 19 deletions(-)

-- 
2.43.0

