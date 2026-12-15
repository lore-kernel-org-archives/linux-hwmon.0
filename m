Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.148.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318041;
	b=gGQBgx8jhBT2QFH9mUwlutN+vVGmP4KKElNppj30muHNQlbvXwidYJd18bEk8xNQ7Jqu
	 E5ivbYF9UU09iySZEHm5NoUoB09yrTc5ih8fHY6y8lGnlU1g/mRnkodvqH6X59b53DLyb
	 JE1csKl0GmuUqV+RL7lzVEhj+KLPntRr/YubyHeKgqqeimmNVZBMxlc5eY7WMTtTiz2DT
	 RXEqLo8GKXs86FJWstyT3soepyaBqk5PfWlm+1d4nEhubhx9znRMmSSt29jkFMNSOzwem
	 k/F6U9ECuRHyefvV3t+OhOUPBVSrGtIJUgYwxPpPnF2e3QD8sAjnKd0OlE2Rc/qZEHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318041;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v0QCu8FXqpLYg4jXGV2FUuBDCwfagE38DymCSv/uE5U=;
	b=rqRmGFUgWrvDBPJnlw55Wfg8plptilmTiMlRZpURyVo7akHDK0yRmSNDA2EaybHNslzI
	 pgMk4yE5DzzN5ZWEKIbbJ0WMNUtoFC2FL0RVFeCqNtsGFNDHib8XKM3nm1Pn4QvbouwOU
	 yN3Uy1LRPmImkH4W4LRk7GtMJW5DuQoa8Lnq03+20Fs9d5j9G8nl2jtFXewRtUBsbvFIk
	 g+HfSNO4ac7zGxYHD8PPbxwukTzAaUravijwav0ysUBfjdyyn/CWKr2mThmdngLhGSxx4
	 g5CUBIyNfclhw3Ow4mvRZTdFoteRotdZFvLkLYyYRfSYIvHcCbIG8TaSbtrEFBcebGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lenovo.com;
	spf=pass smtp.mailfrom=lenovo.com;
	dkim=pass header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=PvAXM09C;
	arc=none smtp.remote-ip=148.163.148.104
Received: from mx0a-00823401.pphosted.com (mx0a-00823401.pphosted.com [148.163.148.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D2B606A68C
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 07:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D2B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lenovo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lenovo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=PvAXM09C
Received: from pps.filterd (m0355087.ppops.net [127.0.0.1])
	by mx0a-00823401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3FVvt3961420;
	Tue, 15 Dec 2026 07:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lenovo.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=DKIM202306; bh=v0QCu8FXqpLYg4jXGV2FUuBDCwfagE38Dy
	mCSv/uE5U=; b=PvAXM09CjlHrPpVGxYXfHkDgxN1MmEYgDXvwG8cDHWJPFobHJh
	4yA2Q/LcSWf7y9sWN9zeebevL9NQiFi715cQQDBU0iieLX5rTcewOkSQ5wDotO4I
	QkgqvtLQWb2WCjmXJ9b0Il7usxfsg1p4Xc8zzkdyzqMXKsJDa9YamRurh1FZBqn8
	X7cejZ43usRMZEy4ATJoocFFioB+qS4lCr7kvmCnssGQIPM3g1PMA8OXUmwlCQzc
	3n9A3CHFTt2waxB8avFVkwRKVKAw/EEL0hVl/MZy7bRxiodMF2u4QPp8dpyAMvuG
	i5lqWnm0SzEdVxtsH3fDYMbl/myyP56fkHyQ==
Received: from hkglppfpool4.lenovo.com ([103.30.235.221])
	by mx0a-00823401.pphosted.com (PPS) with ESMTPS id 4jhk4dkqgp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:00:22 +0000 (GMT)
Received: from shelppfpol1.lenovo.com (unknown [10.122.146.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by hkglppfpool4.lenovo.com (Postfix) with ESMTPS id 4jpSc44HC8zltBr8;
	Tue, 15 Dec 2026 07:00:20 +0000 (UTC)
Received: from lenovo.com (unknown [10.119.171.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by shelppfpol1.lenovo.com (Postfix) with ESMTPS id 4jpSc4087lzYljrk;
	Tue, 15 Dec 2026 07:00:20 +0000 (UTC)
From: Jiqi Li <lijq9@lenovo.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net, jdelvare@suse.com, lijq9@lenovo.com
Subject: [PATCH v1 0/2] hwmon: Add NCT6692D support for the ThinkStation P3 Tower
Date: Tue, 15 Dec 2026 15:00:16 +0800
Message-ID: <20261215070019.32490-1-lijq9@lenovo.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX761wCYmFQ0iq
 nAtlQoNZvMHbxtkRJnnqCRTm5sUNLdSG3/SmnyLTbLO8nKCM9W4d1o1Pe1sIChOE5ffDAShaPK7
 +rdEDcjcMOunIG/pQQvEl0ON/vJzepflH7rGZSJnGt3cBBS11wawdhHAOs3EOp6hAh8UqjdoWw0
 tmHq7QnWMud/MC/ZRV7aHQ/KzuLg/1EZtlFgB17HqXbsE6DFlxJiNKZ5ogZ5ePEBf5fVWiIRqYl
 NAVq/tCg+z+FIqIaGtdpIr/QOZyuuEyUMhxOD8ke/dViqtgokhwyHaov1IwxNJzwf3sJZQ5ctf9
 06MgDjzxkUU2PLnSpzuBWcyu4ky9kf3ZNbpA93bH92qDBSiJOC7+NXFOed0MftaG/NtB3yKNkR8
 0SnQJ6tbIzRV9poKpFcTMx9Uy0GgQ5A0DoslCTPRYcGNkwzZIX/H22NsY/SMsomvjG2qJ+44Vxj
 qKY6kAnF03bjpKwbILw==
X-Proofpoint-GUID: awPCGfH2Jl3RqQ7W0nKGtPlV2dTpR7oK
X-Authority-Analysis: v=2.4 cv=dpVOmFg4 c=1 sm=1 tr=0 ts=6b20e586 cx=c_pps
 a=kYoHdcNGVJUooFJAQZl1vA==:117 a=kYoHdcNGVJUooFJAQZl1vA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=2RTuljz969oO5usasWGy:22
 a=qMr132F7aASziHDET4f3:22 a=5TUwCBmWapfzl4oNLrsA:9
X-Proofpoint-ORIG-GUID: awPCGfH2Jl3RqQ7W0nKGtPlV2dTpR7oK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfXy4rlxj/XTHFr
 nFrMj16tMDIb0zYbq3Gv9EaCG00pXOnzqK/w/AH7nYNTRRQV3rU/bsOr/KknoNypAG7ctaWnpUL
 xFfToKkn6Uts6JDqFH5kxkNGCGosza0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 adultscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=-20
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150027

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

 Documentation/hwmon/lenovo-shm-sensors.rst |  5 +++-
 drivers/hwmon/lenovo-shm-sensors.c         | 33 ++++++++++++++++++++++
 2 files changed, 37 insertions(+), 1 deletion(-)

-- 
2.43.0

